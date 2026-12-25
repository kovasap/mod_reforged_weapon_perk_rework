// =========================================================================================
// Hammer Perks Rework (pg.rf_hammer)
// =========================================================================================
//   - Hammer Mastery (perk.wpr_hammer_mastery, T3): in scripts/skills/perks/
//   - Breakthrough (perk.rf_deep_impact, T4):
//       * -20% Fatigue cost for Shatter
//       * Shatter gains +5% Hitchance
//       * Knockback chance = Ranged Skill %, +1 tile per 40 Ranged Skill (Hardened)
//       * Stagger chance = Initiative % (Hardened)
//       * (Pummel unlock moved to Hammer Mastery)
//   - Full Force (perk.rf_rattle, T6): unchanged from Hardened
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_deep_impact", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.8;
	q.m.WPR_ShatterHitChanceBonus <- 5;

	q.create = @(__original) function()
	{
		__original();
		this.m.Order = ::Const.SkillOrder.Any;
	}

	// Pummel unlock moved to Hammer Mastery (perk.wpr_hammer_mastery)
	q.onAdded = @() function() {}
	q.onEquip = @() function( _item ) {}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (skill.getID() == "actives.shatter")
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}

	q.onAnySkillUsed = @(__original) function( _skill, _targetEntity, _properties )
	{
		__original(_skill, _targetEntity, _properties);

		if (_skill != null && _skill.getID() == "actives.shatter")
		{
			_properties.MeleeSkill += this.m.WPR_ShatterHitChanceBonus;
		}
	}

	q.onGetHitFactors = @(__original) function( _skill, _targetTile, _tooltip )
	{
		__original(_skill, _targetTile, _tooltip);

		if (_skill != null && _skill.getID() == "actives.shatter")
		{
			_tooltip.push({
				icon = "ui/tooltips/positive.png",
				text = ::MSU.Text.colorizeValue(this.m.WPR_ShatterHitChanceBonus, {AddSign = true, AddPercent = true}) + " " + this.getName(),
			});
		}
	}

	q.onQueryTooltip = @(__original) function( _skill, _tooltip )
	{
		__original(_skill, _tooltip);

		if (_skill != null && _skill.getID() == "actives.shatter")
		{
			_tooltip.push({
				id = 101,
				type = "text",
				icon = "ui/icons/hitchance.png",
				text = "Has " + ::MSU.Text.colorizeValue(this.m.WPR_ShatterHitChanceBonus, {AddSign = true, AddPercent = true}) + ::Reforged.Mod.Tooltips.parseString(" [chance to hit|Concept.Hitchance]"),
			});
		}
	}
});
