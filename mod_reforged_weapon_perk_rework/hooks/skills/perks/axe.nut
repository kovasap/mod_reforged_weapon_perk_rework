// =========================================================================================
// Axe & Shield Breaker Perks Rework
// =========================================================================================
//   - Shield Breaker (perk.rf_dismantle, Shared: Axe/Hammer/Mace/Cleaver/Sword/Throwable, T2):
//       * -20% Fatigue cost for Split Shield and Throw Spear
//       * Deal +100% (2x) Shield Damage with Split Shield and Throw Spear
//       * Split Shield applies Dazed for 1 turn
//   - Dismemberment (perk.rf_dismemberment, Axe, T6):
//       * -20% Fatigue cost for Chop, Split Man, and Hew
//       * Upgrade inflicted injury from lowest threshold to highest threshold (Hardened)
//       * +20% chance to hit the body part with the most temporary injuries (Hardened)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_dismantle", function(q)
{
	q.m.ArmorDamagePct = 0.0;
	q.m.ShieldDamageMult = 2.0;
	q.m.WPR_FatigueCostMult <- 0.8;

	q.create = @(__original) function()
	{
		__original();
		this.m.Order = ::Const.SkillOrder.Any;
	}

	q.WPR_isShieldBreakSkill <- function( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;
		local id = _skill.getID();
		return id == "actives.split_shield" || id == "actives.throw_spear";
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (this.WPR_isShieldBreakSkill(skill))
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}

	// Overwrite Hardened's onAnySkillUsed so we only grant 2x Shield Damage (no +40% Armor Damage)
	// and apply it cleanly to Split Shield (any weapon) and Throw Spear (without double-stacking Toolbox).
	q.onAnySkillUsed = @() function( _skill, _targetEntity, _properties )
	{
		if (!this.WPR_isShieldBreakSkill(_skill)) return;

		if (_skill.getID() == "actives.throw_spear" && this.getContainer().hasSkill("perk.rf_hybridization"))
		{
			return;
		}

		_properties.ShieldDamageMult *= this.m.ShieldDamageMult;
	}

	q.onAnySkillExecuted = @(__original) function( _skill, _targetTile, _targetEntity, _forFree )
	{
		__original(_skill, _targetTile, _targetEntity, _forFree);

		if (_skill == null || _skill.getID() != "actives.split_shield") return;
		if (_targetTile == null || !_targetTile.IsOccupiedByActor) return;

		local target = _targetTile.getEntity();
		if (::MSU.isNull(target) || !target.isAlive() || target.isDying()) return;
		if (target.getCurrentProperties().IsImmuneToDaze) return;

		local effect = ::new("scripts/skills/effects/dazed_effect");
		target.getSkills().add(effect);
		effect.setTurns(1);

		local actor = this.getContainer().getActor();
		if (!actor.isHiddenToPlayer() && target.getTile().IsVisibleForPlayer)
		{
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " dazes " + ::Const.UI.getColorizedEntityName(target) + " for 1 turn");
		}
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_dismemberment", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.8;

	q.create = @(__original) function()
	{
		__original();
		this.m.Order = ::Const.SkillOrder.Any;
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			// Note: Poleaxe's Hew (rf_hew_skill) shares m.ID == "actives.chop"
			local id = skill.getID();
			if (id == "actives.chop" || id == "actives.split_man")
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}
});
