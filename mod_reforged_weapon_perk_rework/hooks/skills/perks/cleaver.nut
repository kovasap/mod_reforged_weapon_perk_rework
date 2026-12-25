// =========================================================================================
// Cleaver Perks Rework (pg.rf_cleaver)
// =========================================================================================
//   - Finisher (perk.rf_mauler, T2):
//       * -20% Fatigue cost for Decapitate
//       * Once per round during your turn, moving next to an injured enemy recovers 3 AP
//   - Sanguinary (perk.rf_sanguinary, T6):
//       * -20% Fatigue cost for Cleave, Heavy Cleave, Great Cleave, Voulge Cleave, and Whip
//       * Non-AoE Cleaver attacks that inflict Bleeding inflict 5 additional stacks
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_mauler", function(q)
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
			if (skill.getID() == "actives.decapitate")
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_sanguinary", function(q)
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
			switch (skill.getID())
			{
				case "actives.cleave":
				case "actives.rf_heavy_cleave":
				case "actives.rf_great_cleave":
				case "actives.rf_voulge_cleave":
				case "actives.whip":
					skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
					break;
			}
		}
	}
});
