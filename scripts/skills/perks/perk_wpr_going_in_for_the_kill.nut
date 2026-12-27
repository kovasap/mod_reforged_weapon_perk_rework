// =========================================================================================
// Going in for the Kill (Dagger — Tier 4)
// =========================================================================================
//   - -20% Fatigue cost for Deathblow and Puncture
//   - Deathblow and Puncture cost -1 AP
//   - Puncture deals +10% more Damage if the target is injured
// =========================================================================================

this.perk_wpr_going_in_for_the_kill <- ::inherit("scripts/skills/skill", {
	m = {
		FatigueCostMult = 0.8,
		ActionPointDiscount = -1,
		PunctureInjuredDamageMult = 1.1
	},

	function create()
	{
		this.m.ID = "perk.wpr_going_in_for_the_kill";
		this.m.Name = ::Const.Strings.PerkName.WPR_GoingInForTheKill;
		this.m.Description = ::Const.Strings.PerkDescription.WPR_GoingInForTheKill;
		this.m.Icon = "ui/perks/perk_wpr_going_in_for_the_kill.png";
		this.m.Type = ::Const.SkillType.Perk;
		this.m.Order = ::Const.SkillOrder.Any;
	}

	function onAfterUpdate( _properties )
	{
		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			local id = skill.getID();
			if (id == "actives.deathblow" || id == "actives.puncture")
			{
				skill.m.FatigueCostMult *= this.m.FatigueCostMult;
				skill.m.ActionPointCost = ::Math.max(0, skill.m.ActionPointCost + this.m.ActionPointDiscount);
			}
		}
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill == null || _skill.getID() != "actives.puncture") return;
		if (::MSU.isNull(_targetEntity)) return;

		if (_targetEntity.getSkills().hasSkillOfType(::Const.SkillType.TemporaryInjury))
		{
			_properties.DamageTotalMult *= this.m.PunctureInjuredDamageMult;
		}
	}
});
