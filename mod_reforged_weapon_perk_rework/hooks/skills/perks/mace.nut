// =========================================================================================
// Mace Perks Rework (pg.rf_mace)
// =========================================================================================
//   - Perk 1 (T3): Shockwave (perk.rf_concussive_strikes) — Stunning & Dazing Control
//       * Knock Out and Knock Over have a 100% chance to stun (from Mace Mastery)
//       * Strike Down stuns for an additional Turn (from Mace Mastery)
//       * Stunning or killing an enemy applies Dazed (1 turn) to adjacent enemies
//       * Hitting a Staggered character applies Dazed for 1 Turn (from Mace Mastery)
//   - Perk 2 (T5): Bone Breaker (perk.rf_bone_breaker) — Crushing Trauma & Injuries
//       * Armor Damage counts as additional Hitpoint Damage for inflicting injuries
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_concussive_strikes", function(q)
{
	q.m.HD_DazedDuration <- 1;

	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		// In Hardened, IsSpecializedInMaces solely upgrades Knock Out & Knock Over to 100% stun
		_properties.IsSpecializedInMaces = true;
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().m.Skills)
		{
			if (skill.getID() == "actives.strike_down")
			{
				skill.m.HD_StunDuration += 1;
			}
		}
	}

	q.onTargetHit = @(__original) function( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		__original(_skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor);

		if (!this.WPR_isDazeTargetValid(_targetEntity)) return;
		if (_skill == null || !_skill.isActive() || !this.isSkillValid(_skill)) return;

		local effect = ::new("scripts/skills/effects/dazed_effect");
		_targetEntity.getSkills().add(effect);
		effect.setTurns(this.m.HD_DazedDuration);

		local actor = this.getContainer().getActor();
		if (!actor.isHiddenToPlayer() && _targetEntity.getTile().IsVisibleForPlayer)
		{
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " has dazed " + ::Const.UI.getColorizedEntityName(_targetEntity) + " for " + ::MSU.Text.colorPositive(this.m.HD_DazedDuration) + " turn");
		}
	}

	q.WPR_isDazeTargetValid <- function( _target )
	{
		if (::MSU.isNull(_target) || !_target.isAlive()) return false;
		if (_target.getCurrentProperties().IsImmuneToDaze) return false;
		if (!_target.getSkills().hasSkill("effects.staggered")) return false;
		if (_target.getSkills().hasSkill("effects.dazed")) return false;

		return true;
	}
});
