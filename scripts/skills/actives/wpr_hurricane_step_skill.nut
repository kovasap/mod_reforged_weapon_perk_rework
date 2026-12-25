// Free 1-tile movement granted after using Hurricane of Steel's surrounding AoE attacks
this.wpr_hurricane_step_skill <- ::inherit("scripts/skills/skill", {
	m = {
		IsSpent = true
	},

	function create()
	{
		this.m.ID = "actives.wpr_hurricane_step";
		this.m.Name = "Hurricane Step";
		this.m.Description = "Carry the momentum of your sweeping attack into a free single-tile step, ignoring Zone of Control.";
		this.m.Icon = "skills/rf_passing_step_skill.png";
		this.m.IconDisabled = "skills/rf_passing_step_skill_sw.png";
		this.m.Overlay = "rf_passing_step_skill";
		this.m.SoundOnUse = [
			"sounds/combat/footwork_01.wav"
		];
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.Last;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsTargetingActor = false;
		this.m.IsVisibleTileNeeded = false;
		this.m.IsIgnoredAsAOO = true;
		this.m.ActionPointCost = 0;
		this.m.FatigueCost = 0;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
		this.m.MaxLevelDifference = 1;
	}

	function getTooltip()
	{
		local ret = this.skill.getDefaultUtilityTooltip();

		ret.push({
			id = 10,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Reforged.Mod.Tooltips.parseString("Move to an adjacent empty tile for free, ignoring [Zone of Control|Concept.ZoneOfControl]")
		});

		local actor = this.getContainer().getActor();
		if (actor.getCurrentProperties().IsRooted)
		{
			ret.push({
				id = 21,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::MSU.Text.colorNegative("Cannot be used while rooted")
			});
		}

		if (this.m.IsSpent)
		{
			ret.push({
				id = 22,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::MSU.Text.colorNegative("Can only be used immediately after using Round Swing, Thresh, or another surrounding AoE attack")
			});
		}

		return ret;
	}

	function hasEmptyAdjacentTile( _tile )
	{
		if (_tile == null) return false;

		for (local i = 0; i < 6; i++)
		{
			if (!_tile.hasNextTile(i)) continue;
			local nextTile = _tile.getNextTile(i);
			if (nextTile.IsEmpty && ::Math.abs(nextTile.Level - _tile.Level) <= this.m.MaxLevelDifference)
			{
				return true;
			}
		}

		return false;
	}

	function isUsable()
	{
		local actor = this.getContainer().getActor();
		return !this.m.IsSpent && this.skill.isUsable() && !actor.getCurrentProperties().IsRooted && actor.isPlacedOnMap() && this.hasEmptyAdjacentTile(actor.getTile());
	}

	function onVerifyTarget( _originTile, _targetTile )
	{
		return this.skill.onVerifyTarget(_originTile, _targetTile) && _targetTile.IsEmpty;
	}

	function onUse( _user, _targetTile )
	{
		::Tactical.getNavigator().teleport(_user, _targetTile, null, null, false);
		this.m.IsSpent = true;
		return true;
	}

	function unlockStep()
	{
		this.m.IsSpent = false;
	}

	function onMovementFinished()
	{
		this.m.IsSpent = true;
	}

	function onBeforeAnySkillExecuted( _skill, _targetTile, _targetEntity, _forFree )
	{
		if (_skill != this && !_forFree)
		{
			this.m.IsSpent = true;
		}
	}

	function onPayForItemAction( _skill, _items )
	{
		this.m.IsSpent = true;
	}

	function onWaitTurn()
	{
		this.m.IsSpent = true;
	}

	function onTurnStart()
	{
		this.m.IsSpent = true;
	}

	function onTurnEnd()
	{
		this.m.IsSpent = true;
	}

	function onCombatStarted()
	{
		this.m.IsSpent = true;
	}

	function onCombatFinished()
	{
		this.skill.onCombatFinished();
		this.m.IsSpent = true;
	}
});
