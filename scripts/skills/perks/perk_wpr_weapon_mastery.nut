this.perk_wpr_weapon_mastery <- ::inherit("scripts/skills/skill", {
	m = {
		FatigueCostMult = 0.8
	},

	function create()
	{
		this.m.ID = "perk.wpr_weapon_mastery";
		this.m.Name = ::Const.Strings.PerkName.WPR_WeaponMastery;
		this.m.Description = ::Const.Strings.PerkDescription.WPR_WeaponMastery;
		this.m.Icon = "ui/perks/perk_24.png";
		this.m.Type = ::Const.SkillType.Perk;
		this.m.Order = ::Const.SkillOrder.Any;
	}

	function onAfterUpdate( _properties )
	{
		if (this.m.FatigueCostMult == 1.0) return;

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (::MSU.isNull(skill.getItem())) continue;
			if (!skill.getItem().isItemType(::Const.Items.ItemType.Weapon)) continue;

			skill.m.FatigueCostMult *= this.m.FatigueCostMult;
		}
	}
});
