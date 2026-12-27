// =========================================================================================
// Stand Your Ground (Spear — Tier 1)
// =========================================================================================
//   - -20% Fatigue cost for Spearwall
//   - Spearwall can be used while engaged in melee and is no longer disabled when enemies
//     overcome it
// =========================================================================================

this.perk_wpr_stand_your_ground <- ::inherit("scripts/skills/skill", {
	m = {
		FatigueCostMult = 0.8
	},

	function create()
	{
		this.m.ID = "perk.wpr_stand_your_ground";
		this.m.Name = ::Const.Strings.PerkName.WPR_StandYourGround;
		this.m.Description = ::Const.Strings.PerkDescription.WPR_StandYourGround;
		this.m.Icon = "ui/perks/perk_wpr_stand_your_ground.png";
		this.m.Type = ::Const.SkillType.Perk;
		this.m.Order = ::Const.SkillOrder.Any;
	}

	function onUpdate( _properties )
	{
		// Allows Spearwall while engaged in melee and prevents it from ending when overcome
		_properties.IsSpecializedInSpears = true;
	}

	function onAfterUpdate( _properties )
	{
		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (skill.getID() == "actives.spearwall")
			{
				skill.m.FatigueCostMult *= this.m.FatigueCostMult;
			}
		}
	}
});
