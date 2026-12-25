// =========================================================================================
// Quick Shot (Bow — Tier 4)
// =========================================================================================
//   - -20% Fatigue cost for Quick Shot
//   - Quick Shot costs -1 AP to use
//   - Every subsequent use of Quick Shot on the same turn has -10% Hitchance (stacking)
// =========================================================================================

this.perk_wpr_quick_shot <- ::inherit("scripts/skills/skill", {
	m = {
		FatigueCostMult = 0.8,
		ActionPointDiscount = -1,
		HitChancePenaltyPerUse = -10,
		UsesThisTurn = 0
	},

	function create()
	{
		this.m.ID = "perk.wpr_quick_shot";
		this.m.Name = ::Const.Strings.PerkName.WPR_QuickShot;
		this.m.Description = ::Const.Strings.PerkDescription.WPR_QuickShot;
		this.m.Icon = "ui/perks/perk_rf_hip_shooter.png";
		this.m.Type = ::Const.SkillType.Perk;
		this.m.Order = ::Const.SkillOrder.Any;
	}

	function onAfterUpdate( _properties )
	{
		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (skill.getID() == "actives.quick_shot")
			{
				skill.m.FatigueCostMult *= this.m.FatigueCostMult;
				skill.m.ActionPointCost = ::Math.max(0, skill.m.ActionPointCost + this.m.ActionPointDiscount);
			}
		}
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill == null || _skill.getID() != "actives.quick_shot") return;

		if (this.m.UsesThisTurn > 0)
		{
			_properties.RangedSkill += this.m.UsesThisTurn * this.m.HitChancePenaltyPerUse;
		}
	}

	function onGetHitFactors( _skill, _targetTile, _tooltip )
	{
		if (_skill == null || _skill.getID() != "actives.quick_shot") return;
		if (this.m.UsesThisTurn <= 0) return;

		local penalty = this.m.UsesThisTurn * this.m.HitChancePenaltyPerUse;
		_tooltip.push({
			icon = "ui/tooltips/negative.png",
			text = ::MSU.Text.colorNegative(penalty + "% ") + this.getName(),
		});
	}

	function onReallyAfterSkillExecuted( _skill, _targetTile, _success )
	{
		if (_skill != null && _skill.getID() == "actives.quick_shot")
		{
			this.m.UsesThisTurn++;
		}
	}

	function onTurnStart()
	{
		this.m.UsesThisTurn = 0;
	}

	function onTurnEnd()
	{
		this.m.UsesThisTurn = 0;
	}

	function onCombatFinished()
	{
		this.skill.onCombatFinished();
		this.m.UsesThisTurn = 0;
	}
});
