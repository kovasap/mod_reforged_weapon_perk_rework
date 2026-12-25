// Status effect applied by Control the Engagement when Hook or Repel moves an enemy
// next to a friendly character: grants +20% damage on that character's first attack
// against the moved enemy on their next turn.
this.wpr_control_opportunity_effect <- ::inherit("scripts/skills/skill", {
	m = {
		DamageMult = 1.2,
		Targets = {} // targetEntityID -> { Name = string, TurnsLeft = int }
	},

	function create()
	{
		this.m.ID = "effects.wpr_control_opportunity";
		this.m.Name = "Controlled Engagement";
		this.m.Description = "An enemy was forced right into your reach, leaving them exposed to a devastating follow-up strike.";
		this.m.Icon = "ui/perks/perk_rf_through_the_ranks.png";
		this.m.Type = ::Const.SkillType.StatusEffect;
		this.m.Order = ::Const.SkillOrder.VeryLast;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsSerialized = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function addTarget( _targetEntity )
	{
		if (::MSU.isNull(_targetEntity)) return;

		local actor = this.getContainer().getActor();
		local turnsLeft = (!::MSU.isNull(actor) && actor.isActiveEntity()) ? 2 : 1;

		this.m.Targets[_targetEntity.getID()] <- {
			Name = _targetEntity.getName(),
			TurnsLeft = turnsLeft
		};
	}

	function getTooltip()
	{
		local ret = this.skill.getTooltip();

		local names = [];
		foreach (id, entry in this.m.Targets)
		{
			names.push(entry.Name);
		}

		local targetList = names.len() > 0 ? names.reduce(@(a, b) a + ", " + b) : "the displaced enemy";
		ret.push({
			id = 10,
			type = "text",
			icon = "ui/icons/regular_damage.png",
			text = "Deal " + ::MSU.Text.colorPositive("+20%") + " more Damage with your first attack against " + targetList
		});

		return ret;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill == null || !_skill.isAttack() || ::MSU.isNull(_targetEntity)) return;

		if (_targetEntity.getID() in this.m.Targets)
		{
			_properties.DamageTotalMult *= this.m.DamageMult;
		}
	}

	function onAnySkillExecuted( _skill, _targetTile, _targetEntity, _forFree )
	{
		if (_skill == null || !_skill.isAttack()) return;

		local target = _targetEntity;
		if (::MSU.isNull(target) && _targetTile != null && _targetTile.IsOccupiedByActor)
		{
			target = _targetTile.getEntity();
		}

		if (!::MSU.isNull(target) && (target.getID() in this.m.Targets))
		{
			delete this.m.Targets[target.getID()];
			if (this.m.Targets.len() == 0)
			{
				this.removeSelf();
			}
		}
	}

	function onTurnEnd()
	{
		local expired = [];
		foreach (id, entry in this.m.Targets)
		{
			entry.TurnsLeft -= 1;
			if (entry.TurnsLeft <= 0)
			{
				expired.push(id);
			}
		}

		foreach (id in expired)
		{
			delete this.m.Targets[id];
		}

		if (this.m.Targets.len() == 0)
		{
			this.removeSelf();
		}
	}

	function onCombatFinished()
	{
		this.skill.onCombatFinished();
		this.m.Targets.clear();
		this.removeSelf();
	}
});
