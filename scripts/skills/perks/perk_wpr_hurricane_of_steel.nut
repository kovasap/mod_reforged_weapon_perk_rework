// =========================================================================================
// Hurricane of Steel (Shared: Axe, Flail — Tier 4)
// =========================================================================================
//   - -20% Fatigue cost for Round Swing, Thresh, and any ability that hits all surrounding targets
//   - Round Swing gains +5% Hitchance
//   - After using the ability, allow a single-tile movement for free (Hurricane Step)
//   - If an ally is hit by the ability, push them one tile away and deal only 20% damage
// =========================================================================================

this.perk_wpr_hurricane_of_steel <- ::inherit("scripts/skills/skill", {
	m = {
		FatigueCostMult = 0.8,
		AllyDamageMult = 0.2
	},

	function create()
	{
		this.m.ID = "perk.wpr_hurricane_of_steel";
		this.m.Name = ::Const.Strings.PerkName.WPR_HurricaneOfSteel;
		this.m.Description = ::Const.Strings.PerkDescription.WPR_HurricaneOfSteel;
		this.m.Icon = "ui/perks/perk_wpr_hurricane_of_steel.png";
		this.m.Type = ::Const.SkillType.Perk;
		this.m.Order = ::Const.SkillOrder.Any;
	}

	function onAdded()
	{
		if (!this.getContainer().hasSkill("actives.wpr_hurricane_step"))
		{
			this.getContainer().add(::new("scripts/skills/actives/wpr_hurricane_step_skill"));
		}
	}

	function onRemoved()
	{
		this.getContainer().removeByID("actives.wpr_hurricane_step");
	}

	function isSurroundingAoESkill( _skill )
	{
		if (_skill == null || !_skill.isActive() || !_skill.isAttack()) return false;
		local id = _skill.getID();
		if (id == "actives.round_swing" || id == "actives.thresh") return true;

		// Catch any modded 6-tile surrounding melee weapon AoE skills
		if (_skill.isAOE() && !_skill.isRanged() && _skill.getMaxRange() == 1 && _skill.m.IsWeaponSkill)
		{
			if (id.find("round_swing") != null || id.find("thresh") != null || id.find("whirlwind") != null)
			{
				return true;
			}
		}

		return false;
	}

	function onAfterUpdate( _properties )
	{
		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (this.isSurroundingAoESkill(skill))
			{
				skill.m.FatigueCostMult *= this.m.FatigueCostMult;
			}
		}
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (!this.isSurroundingAoESkill(_skill)) return;

		local actor = this.getContainer().getActor();
		if (!::MSU.isNull(_targetEntity) && actor.isAlliedWith(_targetEntity))
		{
			_properties.DamageTotalMult *= this.m.AllyDamageMult;
		}
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (!this.isSurroundingAoESkill(_skill)) return;

		local actor = this.getContainer().getActor();
		if (::MSU.isNull(_targetEntity) || !_targetEntity.isAlive() || _targetEntity.isDying()) return;
		if (!actor.isAlliedWith(_targetEntity)) return;
		if (_targetEntity.getCurrentProperties().IsRooted || _targetEntity.getCurrentProperties().IsImmuneToKnockBackAndGrab) return;

		local destTile = ::Hardened.util.findTileToKnockBackTo(actor.getTile(), _targetEntity.getTile(), 1);
		if (destTile == null) return;

		local targetTile = _targetEntity.getTile();
		_targetEntity.setCurrentMovementType(::Const.Tactical.MovementType.Involuntary);
		::Tactical.getNavigator().teleport(_targetEntity, destTile, null, null, true);

		if (!actor.isHiddenToPlayer() && (targetTile.IsVisibleForPlayer || destTile.IsVisibleForPlayer))
		{
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " shoves " + ::Const.UI.getColorizedEntityName(_targetEntity) + " out of the way");
		}
	}

	function onReallyAfterSkillExecuted( _skill, _targetTile, _success )
	{
		if (!this.isSurroundingAoESkill(_skill)) return;

		local actor = this.getContainer().getActor();
		if (!::MSU.isNull(actor) && actor.isActiveEntity())
		{
			local stepSkill = this.getContainer().getSkillByID("actives.wpr_hurricane_step");
			if (stepSkill != null)
			{
				stepSkill.unlockStep();
			}
		}
	}
});
