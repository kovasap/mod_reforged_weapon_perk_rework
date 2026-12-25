// =========================================================================================
// Mace & Shockwave Perks Rework
// =========================================================================================
//   - Shockwave (perk.rf_concussive_strikes, Shared: Mace/Hammer/Flail, T2):
//       * Applies to all 2H non-reach (non-pole) attacks from Mace, Hammer, or Flail
//       * Whenever you stun or kill an enemy, apply Dazed to all enemies adjacent to the
//         target for 1 turn
//   - Concussive Strikes (perk.wpr_concussive_strikes, Mace, T3): in scripts/skills/perks/
//   - Bone Breaker (perk.rf_bone_breaker, Mace, T5):
//       * -20% Fatigue cost for Bash, Cudgel, and Crumble
//       * 75% of Armor Damage dealt counts as additional Hitpoint Damage for injuries
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_concussive_strikes", function(q)
{
	q.m.WPR_DazeTurns <- 1;

	// Applies to all 2H non-reach (non-pole) Mace, Hammer, and Flail attacks
	q.isSkillValid = @() function( _skill )
	{
		if (_skill == null || !_skill.isActive() || !_skill.isAttack() || _skill.isRanged()) return false;

		local skillItem = _skill.getItem();
		if (::MSU.isNull(skillItem) || !skillItem.isItemType(::Const.Items.ItemType.Weapon)) return false;
		if (!skillItem.isItemType(::Const.Items.ItemType.TwoHanded)) return false;
		if (skillItem.getRangeMax() > 1) return false;

		return skillItem.isWeaponType(::Const.Items.WeaponType.Mace)
			|| skillItem.isWeaponType(::Const.Items.WeaponType.Hammer)
			|| skillItem.isWeaponType(::Const.Items.WeaponType.Flail);
	}

	// Override triggerShockwave to apply Dazed for 2 turns (instead of Hardened's 1 turn)
	q.triggerShockwave = @() function( _centreTile )
	{
		local actor = this.getContainer().getActor();
		local adjacentEnemies = ::Tactical.Entities.getHostileActors(actor.getFaction(), _centreTile, 1, true);

		if (_centreTile.IsVisibleForPlayer)
		{
			::Sound.play(::MSU.Array.rand(this.m.HD_SoundOnTrigger), ::Const.Sound.Volume.Skill * 0.5, _centreTile.Pos, 0.4);
			foreach (effect in ::Const.Tactical.HD_Shockwave)
			{
				::Tactical.spawnParticleEffect(false, effect.Brushes, _centreTile, effect.Delay, effect.Quantity, effect.LifeTimeQuantity, effect.SpawnRate, effect.Stages, ::createVec(0, 0));
			}
		}

		foreach (enemy in adjacentEnemies)
		{
			if (!enemy.getCurrentProperties().IsImmuneToDaze)
			{
				local effect = ::new("scripts/skills/effects/dazed_effect");
				enemy.getSkills().add(effect);
				effect.setTurns(this.m.WPR_DazeTurns);
				if (!actor.isHiddenToPlayer() && enemy.getTile().IsVisibleForPlayer)
				{
					::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(actor) + " dazes " + ::Const.UI.getColorizedEntityName(enemy) + " with a shockwave");
				}
			}
		}
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_bone_breaker", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.8;
	q.m.WPR_ArmorDamageInjuryPct <- 0.75;

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			local id = skill.getID();
			if (id == "actives.bash" || id == "actives.cudgel" || id == "actives.crumble")
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}

	// Overwrite Hardened's onTargetHit to convert 75% (instead of 100%) of Armor Damage into
	// Hitpoint Damage for the purpose of inflicting temporary injuries.
	q.onTargetHit = @() function( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (!this.m.Temp_IsInEffect) return;
		this.m.Temp_IsInEffect = false;

		if (this.m.Temp_InjuryMockObject != null)
		{
			this.m.Temp_InjuryMockObject.cleanup();
			this.m.Temp_InjuryMockObject = null;
		}

		if (!_targetEntity.isAlive() || _targetEntity.isDying()) return;

		local hitinfo = ::Tactical.State.MV_getCurrentHitInfo();
		local oldDamageInflictedHitpoints = hitinfo.DamageInflictedHitpoints;
		hitinfo.DamageInflictedHitpoints += ::Math.floor(hitinfo.DamageInflictedArmor * this.m.WPR_ArmorDamageInjuryPct);

		if (_targetEntity.getCurrentProperties().IsAffectedByInjuries && _targetEntity.m.IsAbleToDie && hitinfo.DamageInflictedHitpoints >= ::Const.Combat.InjuryMinDamage && _targetEntity.getCurrentProperties().ThresholdToReceiveInjuryMult != 0 && hitinfo.InjuryThresholdMult != 0 && hitinfo.Injuries != null)
		{
			local boneBreakerInjury = _targetEntity.MV_applyInjury(_skill, hitinfo);

			if (boneBreakerInjury != null)
			{
				if (_targetEntity.isPlayerControlled() || !_targetEntity.isHiddenToPlayer())
				{
					::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_targetEntity) + "\'s " + ::Const.Strings.BodyPartName[hitinfo.BodyPart] + " suffers " + boneBreakerInjury.getNameOnly() + " because of \'Bone Breaker\'!");
				}
			}
		}

		hitinfo.DamageInflictedHitpoints = oldDamageInflictedHitpoints;
	}
});
