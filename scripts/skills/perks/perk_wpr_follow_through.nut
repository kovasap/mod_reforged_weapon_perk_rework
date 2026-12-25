// =========================================================================================
// Follow Through (Shared: Axe, Sword, Cleaver — Tier 4)
// =========================================================================================
//   - -20% Fatigue cost for Split (2H Sword & Bardiche), Swing, Cleaving Split, Cleaving Swing
//   - Split, Swing, Cleaving Split, and Cleaving Swing gain +10% Hitchance
//   - Deal +10% Damage (stacking) for every enemy hit so far during the attack
// =========================================================================================

this.perk_wpr_follow_through <- ::inherit("scripts/skills/skill", {
	m = {
		FatigueCostMult = 0.8,
		CleavingHitChanceBonus = 10,
		DamageBonusPerPriorHit = 0.1,
		IsTracking = false,
		HostileHits = 0
	},

	function create()
	{
		this.m.ID = "perk.wpr_follow_through";
		this.m.Name = ::Const.Strings.PerkName.WPR_FollowThrough;
		this.m.Description = ::Const.Strings.PerkDescription.WPR_FollowThrough;
		this.m.Icon = "ui/perks/perk_devastating_strikes.png";
		this.m.Type = ::Const.SkillType.Perk;
		this.m.Order = ::Const.SkillOrder.Any;
	}

	function isFollowThroughSkill( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;

		switch (_skill.getID())
		{
			case "actives.split":
			case "actives.split_axe":
			case "actives.rf_cleaving_split":
			case "actives.swing":
			case "actives.rf_cleaving_swing":
				return true;
		}

		return false;
	}

	function onAfterUpdate( _properties )
	{
		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (this.isFollowThroughSkill(skill))
			{
				skill.m.FatigueCostMult *= this.m.FatigueCostMult;
			}
		}
	}

	function onReallyBeforeSkillExecuted( _skill, _targetTile )
	{
		this.m.IsTracking = this.isFollowThroughSkill(_skill);
		this.m.HostileHits = 0;
	}

	function onReallyAfterSkillExecuted( _skill, _targetTile, _success )
	{
		this.m.IsTracking = false;
		this.m.HostileHits = 0;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill == null || !_skill.isActive()) return;

		local id = _skill.getID();
		// Split & Swing hitchance is handled via split/swing hooks (setting IsSpecializedInSwords cleanly);
		// Cleaving Split & Cleaving Swing do not check IsSpecializedInSwords so add +10% directly.
		if (id == "actives.rf_cleaving_split" || id == "actives.rf_cleaving_swing")
		{
			_properties.MeleeSkill += this.m.CleavingHitChanceBonus;
		}

		if (this.m.IsTracking && this.m.HostileHits > 0)
		{
			local actor = this.getContainer().getActor();
			if (!::MSU.isNull(_targetEntity) && !actor.isAlliedWith(_targetEntity))
			{
				_properties.DamageTotalMult *= (1.0 + this.m.HostileHits * this.m.DamageBonusPerPriorHit);
			}
		}
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (!this.m.IsTracking) return;

		local actor = this.getContainer().getActor();
		if (!::MSU.isNull(_targetEntity) && !actor.isAlliedWith(_targetEntity))
		{
			this.m.HostileHits++;
		}
	}

	function onGetHitFactors( _skill, _targetTile, _tooltip )
	{
		if (_skill == null) return;
		local id = _skill.getID();
		if (id == "actives.rf_cleaving_split" || id == "actives.rf_cleaving_swing")
		{
			_tooltip.push({
				icon = "ui/tooltips/positive.png",
				text = ::MSU.Text.colorizeValue(this.m.CleavingHitChanceBonus, {AddSign = true, AddPercent = true}) + " " + this.getName(),
			});
		}
	}

	function onQueryTooltip( _skill, _tooltip )
	{
		if (_skill == null) return;
		local id = _skill.getID();
		if (id == "actives.rf_cleaving_split" || id == "actives.rf_cleaving_swing")
		{
			_tooltip.push({
				id = 100,
				type = "text",
				icon = "ui/icons/hitchance.png",
				text = "Has " + ::MSU.Text.colorizeValue(this.m.CleavingHitChanceBonus, {AddSign = true, AddPercent = true}) + ::Reforged.Mod.Tooltips.parseString(" [chance to hit|Concept.Hitchance]"),
			});
		}
	}

	function onCombatFinished()
	{
		this.skill.onCombatFinished();
		this.m.IsTracking = false;
		this.m.HostileHits = 0;
	}
});
