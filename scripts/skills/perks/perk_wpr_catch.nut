// =========================================================================================
// Catch! (Throwable — Tier 5)
// =========================================================================================
//   - -20% Fatigue cost for all throwable attacks (except Throw Spear, covered by Shield Breaker)
//   - Your first Throwable attack each round deals +30% Damage
//   - Once per round, after using a Throwable attack, swapping any item is a free action
//   - After moving 3 tiles during your turn, Throwable attacks cost -5 AP until you use a
//     Throwable attack, wait, or end your turn
// =========================================================================================

this.perk_wpr_catch <- ::inherit("scripts/skills/skill", {
	m = {
		FatigueCostMult = 0.8,
		DamageTotalMult = 1.3,
		ActionPointModifierTile = -5,
		TilesNeededForDiscount = 3,

		GainedQuickSwitchThisRound = false,
		HasQuickSwitch = false,
		SkillCounter = null,
		TilesMovedThisTurn = 0,
		PrevTile = null,
		NoDiscountBeforeMovement = true
	},

	function create()
	{
		this.m.ID = "perk.wpr_catch";
		this.m.Name = ::Const.Strings.PerkName.WPR_Catch;
		this.m.Description = ::Const.Strings.PerkDescription.WPR_Catch;
		this.m.Icon = "ui/perks/perk_rf_opportunist.png";
		this.m.Overlay = "perk_rf_opportunist";
		this.m.Type = ::Const.SkillType.Perk | ::Const.SkillType.StatusEffect;
		this.m.Order = ::Const.SkillOrder.Any;
	}

	function getTooltip()
	{
		local ret = this.skill.getTooltip();

		if (this.m.HasQuickSwitch)
		{
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Reforged.Mod.Tooltips.parseString("Swapping any item is a free action this [round|Concept.Round]"),
			});
		}

		if (this.getActionPointModifier() != 0)
		{
			ret.push({
				id = 11,
				type = "text",
				icon = "ui/icons/action_points.png",
				text = "Your next Throwable Attack costs " + ::MSU.Text.colorizeValue(this.getActionPointModifier(), {InvertColor = true, AddSign = true}) + ::Reforged.Mod.Tooltips.parseString(" [Action Points|Concept.ActionPoints]"),
			});
			ret.push({
				id = 20,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::Reforged.Mod.Tooltips.parseString("Expires when using a Throwable Attack, [waiting|Concept.Wait] or ending the turn."),
			});
		}

		return ret;
	}

	function isHidden()
	{
		return !this.m.HasQuickSwitch && this.getActionPointModifier() == 0;
	}

	function isThrowableWeaponEquipped()
	{
		local actor = this.getContainer().getActor();
		if (actor.isDisarmed()) return false;
		local weapon = actor.getMainhandItem();
		return weapon != null && weapon.isWeaponType(::Const.Items.WeaponType.Throwing);
	}

	function isSkillValid( _skill )
	{
		if (_skill == null || !_skill.isActive() || !_skill.isAttack()) return false;
		local item = _skill.getItem();
		if (::MSU.isNull(item) || !item.isItemType(::Const.Items.ItemType.Weapon)) return false;
		return item.isWeaponType(::Const.Items.WeaponType.Throwing);
	}

	function getActionPointModifier( _customTilesMoved = null )
	{
		local tilesMoved = _customTilesMoved != null ? _customTilesMoved : this.m.TilesMovedThisTurn;
		return tilesMoved >= this.m.TilesNeededForDiscount ? this.m.ActionPointModifierTile : 0;
	}

	function onAfterUpdate( _properties )
	{
		local actor = this.getContainer().getActor();
		local applyAPDiscount = this.isThrowableWeaponEquipped() && !(actor.isPreviewing() && actor.getPreviewSkill() != null && this.isSkillValid(actor.getPreviewSkill()));
		local additionalPreviewDistance = actor.isPreviewing() && actor.getPreviewMovement() != null ? actor.getPreviewMovement().Tiles : 0;
		local actionPointModifier = applyAPDiscount ? this.getActionPointModifier(this.m.TilesMovedThisTurn + additionalPreviewDistance) : 0;

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (!this.isSkillValid(skill)) continue;

			// Leave Throw Spear's -20% Fatigue exclusively to Shield Breaker to prevent double-stacking
			if (skill.getID() != "actives.throw_spear")
			{
				skill.m.FatigueCostMult *= this.m.FatigueCostMult;
			}

			if (actionPointModifier != 0)
			{
				skill.m.ActionPointCost = ::Math.max(0, skill.m.ActionPointCost + actionPointModifier);
			}
		}
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (!this.isSkillValid(_skill)) return;
		if (this.m.SkillCounter != ::Hardened.Temp.RootSkillCounter) return;

		_properties.DamageTotalMult *= this.m.DamageTotalMult;
	}

	function onReallyBeforeSkillExecuted( _skill, _targetTile )
	{
		if (!this.isSkillValid(_skill)) return;

		if (this.m.SkillCounter == null && ::Const.SkillCounter == ::Hardened.Temp.RootSkillCounter)
		{
			this.m.SkillCounter = ::Hardened.Temp.RootSkillCounter;
		}

		if (!this.m.GainedQuickSwitchThisRound)
		{
			this.m.GainedQuickSwitchThisRound = true;
			this.m.HasQuickSwitch = true;
		}
	}

	function onAnySkillExecuted( _skill, _targetTile, _targetEntity, _forFree )
	{
		if (this.isSkillValid(_skill) && this.getActionPointModifier() != 0)
		{
			this.m.TilesMovedThisTurn = 0;
		}
	}

	function onMovementStarted( _tile, _numTiles )
	{
		this.m.NoDiscountBeforeMovement = (this.getActionPointModifier() == 0);

		if (this.isThrowableWeaponEquipped() && this.getContainer().getActor().isActiveEntity())
		{
			this.m.TilesMovedThisTurn += _numTiles;
			if (_numTiles == 0)
			{
				this.m.PrevTile = _tile;
			}
		}
	}

	function onMovementFinished()
	{
		if (this.isThrowableWeaponEquipped() && this.m.PrevTile != null)
		{
			this.m.TilesMovedThisTurn += this.getContainer().getActor().getTile().getDistanceTo(this.m.PrevTile);
			this.m.PrevTile = null;
		}

		if (this.m.NoDiscountBeforeMovement && this.getActionPointModifier() != 0)
		{
			this.spawnIcon(this.m.Overlay, this.getContainer().getActor().getTile());
		}
	}

	function onPayForItemAction( _skill, _items )
	{
		if (_skill == this)
		{
			this.m.HasQuickSwitch = false;
		}
	}

	function getItemActionCost( _items )
	{
		if (!this.m.HasQuickSwitch) return null;

		local involvedItems = 0;
		foreach (item in _items)
		{
			if (item != null) involvedItems++;
		}
		if (involvedItems > 2) return null;

		return 0;
	}

	function onNewRound()
	{
		this.m.GainedQuickSwitchThisRound = false;
		this.m.HasQuickSwitch = false;
		this.m.SkillCounter = null;
	}

	function onTurnStart()
	{
		this.m.TilesMovedThisTurn = 0;
	}

	function onWaitTurn()
	{
		this.m.TilesMovedThisTurn = 0;
	}

	function onTurnEnd()
	{
		this.m.TilesMovedThisTurn = 0;
	}

	function onCombatFinished()
	{
		this.skill.onCombatFinished();
		this.m.GainedQuickSwitchThisRound = false;
		this.m.HasQuickSwitch = false;
		this.m.SkillCounter = null;
		this.m.TilesMovedThisTurn = 0;
		this.m.PrevTile = null;
	}
});
