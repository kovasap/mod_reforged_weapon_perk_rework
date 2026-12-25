// =========================================================================================
// Concussive Strikes (Mace — Tier 3)
// =========================================================================================
//   - -20% Fatigue cost for Knock Out, Strike Down, and Knock Over
//   - Knock Out and Knock Over have a 100% chance to apply Stunned
//   - Strike Down stuns the target for +1 additional turn
// =========================================================================================

this.perk_wpr_concussive_strikes <- ::inherit("scripts/skills/skill", {
	m = {
		FatigueCostMult = 0.8
	},

	function create()
	{
		this.m.ID = "perk.wpr_concussive_strikes";
		this.m.Name = ::Const.Strings.PerkName.WPR_ConcussiveStrikes;
		this.m.Description = ::Const.Strings.PerkDescription.WPR_ConcussiveStrikes;
		this.m.Icon = "ui/perks/perk_rf_bear_down.png";
		this.m.Type = ::Const.SkillType.Perk;
		this.m.Order = ::Const.SkillOrder.Any;
	}

	function onUpdate( _properties )
	{
		// Grants Knock Out and Knock Over 100% stun chance
		_properties.IsSpecializedInMaces = true;
	}

	function onAfterUpdate( _properties )
	{
		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			local id = skill.getID();
			if (id == "actives.knock_out" || id == "actives.strike_down" || id == "actives.knock_over")
			{
				skill.m.FatigueCostMult *= this.m.FatigueCostMult;

				if (id == "actives.strike_down" && ("HD_StunDuration" in skill.m))
				{
					skill.m.HD_StunDuration += 1;
				}
			}
		}
	}
});
