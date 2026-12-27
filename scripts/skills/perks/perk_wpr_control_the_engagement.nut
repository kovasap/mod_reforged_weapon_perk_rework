// =========================================================================================
// Control the Engagement (Shared: Polearm, Spear — Tier 3)
// =========================================================================================
//   - -20% Fatigue cost for Hook and Repel
//   - Hook and Repel gain +15% Hitchance
//   - Trigger a positive morale check for all friendly characters that Hook/Repel moved an
//     enemy away from
//   - If Hook/Repel moves an enemy next to a friendly character, that character deals +20%
//     more damage to the moved enemy with their first attack against them on their next turn
//   - Making an enemy take fall damage with Hook/Repel is guaranteed to cause an injury
// =========================================================================================
// Note: Morale checks, +20% follow-up buff, and guaranteed fall injuries are triggered from
// the Hook & Repel active hooks in `hooks/skills/actives/baseline_weapon_skills.nut`.
// =========================================================================================

this.perk_wpr_control_the_engagement <- ::inherit("scripts/skills/skill", {
	m = {
		FatigueCostMult = 0.8,
		DisplacementHitChanceBonus = 15
	},

	function create()
	{
		this.m.ID = "perk.wpr_control_the_engagement";
		this.m.Name = ::Const.Strings.PerkName.WPR_ControlTheEngagement;
		this.m.Description = ::Const.Strings.PerkDescription.WPR_ControlTheEngagement;
		this.m.Icon = "ui/perks/perk_wpr_control_the_engagement.png";
		this.m.Type = ::Const.SkillType.Perk;
		this.m.Order = ::Const.SkillOrder.Any;
	}

	function isDisplacementSkill( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;
		local id = _skill.getID();
		return id == "actives.hook" || id == "actives.repel";
	}

	function onAfterUpdate( _properties )
	{
		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (this.isDisplacementSkill(skill))
			{
				skill.m.FatigueCostMult *= this.m.FatigueCostMult;
			}
		}
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (this.isDisplacementSkill(_skill))
		{
			_properties.MeleeSkill += this.m.DisplacementHitChanceBonus;
		}
	}

	function onGetHitFactors( _skill, _targetTile, _tooltip )
	{
		if (this.isDisplacementSkill(_skill))
		{
			_tooltip.push({
				icon = "ui/tooltips/positive.png",
				text = ::MSU.Text.colorizeValue(this.m.DisplacementHitChanceBonus, {AddSign = true, AddPercent = true}) + " " + this.getName(),
			});
		}
	}

	function onQueryTooltip( _skill, _tooltip )
	{
		if (this.isDisplacementSkill(_skill))
		{
			_tooltip.push({
				id = 100,
				type = "text",
				icon = "ui/icons/hitchance.png",
				text = "Has " + ::MSU.Text.colorizeValue(this.m.DisplacementHitChanceBonus, {AddSign = true, AddPercent = true}) + ::Reforged.Mod.Tooltips.parseString(" [chance to hit|Concept.Hitchance]"),
			});
		}
	}
});
