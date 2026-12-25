// =========================================================================================
// Flail Perks Rework (pg.rf_flail)
// =========================================================================================
//   - Flail Mastery (perk.mastery.flail, T2):
//       * -20% Fatigue cost for Flail, Lash, Hail, Cascade, Pound, Poleflail, and Pole Lash
//       * Lash, Hail, and Pole Lash ignore shield defense bonuses (not Shieldwall)
//       * After using any Flail skill, gain From all Sides
//       * (Pound 50% headshot stun is built-in, so HD_HeadshotStunChanceAdd = 0)
//   - Whirling Death (perk.rf_whirling_death, T4):
//       * -20% Fatigue cost for Whirling Death
//       * Unlock Whirling Death stance (Hardened)
//   - Flail Spinner (perk.rf_flail_spinner, T7): unchanged from Hardened
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_mastery_flail", function(q)
{
	q.m.HD_FatigueCostMult = 1.0;
	q.m.HD_HeadshotStunChanceAdd = 0;
	q.m.WPR_FatigueCostMult <- 0.8;

	q.create = @(__original) function()
	{
		__original();
		this.m.Icon = "ui/perks/perk_rf_from_all_sides.png";
		this.m.Order = ::Const.SkillOrder.Any;
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			switch (skill.getID())
			{
				case "actives.flail":
				case "actives.lash":
				case "actives.hail":
				case "actives.cascade":
				case "actives.pound":
				case "actives.rf_flail_pole":
				case "actives.rf_lash_pole":
					skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
					break;
			}
		}
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_whirling_death", function(q)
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
			if (skill.getID() == "actives.hd_whirling_death")
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}
});
