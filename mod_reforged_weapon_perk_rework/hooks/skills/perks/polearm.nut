// =========================================================================================
// Polearm Perks Rework (pg.rf_polearm)
// =========================================================================================
//   - Long Reach (perk.rf_long_reach, T2):
//       * -20% Fatigue cost for Strike (excluding Halberd Sunder), Impale, Reap, and Rupture
//       * Targetable enemies at 2 tiles count as surrounded while not your turn
//         (also fixes Hardened's inverted isActiveEntity() check)
//   - Leverage (perk.rf_leverage, T7):
//       * First Polearm attack each turn costs -1 AP per adjacent ally (Hardened)
//       * Gain Bolster (1/round positive Morale Check for adjacent allies)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_long_reach", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.8;

	q.create = @(__original) function()
	{
		__original();
		this.m.Order = ::Const.SkillOrder.Any;
	}

	// Fix Hardened's inverted `if (!actor.isActiveEntity())` bug so Long Reach is active
	// while it is NOT your turn, matching its tooltip and Hardened's inline comment.
	q.isEnabled = @() function()
	{
		local actor = this.getContainer().getActor();
		if (actor.isActiveEntity()) return false;
		if (actor.getCurrentProperties().IsStunned) return false;
		if (actor.getMoraleState() == ::Const.MoraleState.Fleeing) return false;

		if (this.m.RequiredWeaponType == null) return true;
		if (actor.isDisarmed()) return false;

		local weapon = actor.getMainhandItem();
		return weapon != null && weapon.isWeaponType(this.m.RequiredWeaponType);
	}

	q.WPR_isLongReachFatigueSkill <- function( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;

		// Exclude Halberd's Sunder (which inherits strike_skill without changing m.ID);
		// Sunder is covered by Can Opener instead.
		if ((("ClassName" in _skill) && _skill.ClassName == "rf_halberd_sunder_skill") || _skill.getName() == "Sunder")
		{
			return false;
		}

		switch (_skill.getID())
		{
			case "actives.strike":
			case "actives.impale":
			case "actives.rupture":
			case "actives.reap":
				return true;
		}

		return false;
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (this.WPR_isLongReachFatigueSkill(skill))
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_leverage", function(q)
{
	q.onAdded = @(__original) function()
	{
		__original();
		this.getContainer().add(::Reforged.new("scripts/skills/perks/perk_rf_bolster", function(o)
		{
			o.m.IsSerialized = false;
			o.m.IsRefundable = false;
		}));
	}

	q.onRemoved = @(__original) function()
	{
		__original();
		this.getContainer().removeByStackByID("perk.rf_bolster", false);
	}
});
