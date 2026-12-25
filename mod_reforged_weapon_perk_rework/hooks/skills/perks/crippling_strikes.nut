// =========================================================================================
// Crippling Strikes Rework (Vigorous — Tier 3)
// =========================================================================================
// Replaces Crippling Strikes in the Vigorous perk group (moved from Tier 1 to Tier 3):
//   - Existing Crippling Strikes effect (33% lower threshold to inflict injuries)
//   - -20% Fatigue cost for Gash and Gouge
//   - Gash becomes 100% more effective at inflicting Injuries (50% lower injury threshold)
//     (applied in baseline_weapon_skills.nut when actor has perk.crippling_strikes)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_crippling_strikes", function(q)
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
			local id = skill.getID();
			if (id == "actives.gash" || id == "actives.rf_gouge")
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}
});
