// =========================================================================================
// Disarming (Shared: Axe, Cleaver — Tier 4)
// =========================================================================================
//   - -20% Fatigue cost for Disarm and Bearded Blade
//   - Unlock Bearded Blade (Axes)
//   - Disarm gains +10% Hitchance
//   - Deal +50% Critical Damage when hitting an Unarmed character in the Body (Axes & Cleavers)
// =========================================================================================

this.perk_wpr_disarming <- ::inherit("scripts/skills/skill", {
	m = {
		FatigueCostMult = 0.8,
		DisarmHitChanceBonus = 10,
		UnarmedCritDamagePct = 0.5
	},

	function create()
	{
		this.m.ID = "perk.wpr_disarming";
		this.m.Name = ::Const.Strings.PerkName.WPR_Disarming;
		this.m.Description = ::Const.Strings.PerkDescription.WPR_Disarming;
		this.m.Icon = "ui/perks/perk_wpr_disarming.png";
		this.m.Type = ::Const.SkillType.Perk;
		this.m.Order = ::Const.SkillOrder.Any;
	}

	function onAdded()
	{
		local equippedItem = this.getContainer().getActor().getMainhandItem();
		if (equippedItem != null) this.onEquip(equippedItem);
	}

	function onEquip( _item )
	{
		if (!_item.isItemType(::Const.Items.ItemType.Weapon)) return;
		if (!_item.isWeaponType(::Const.Items.WeaponType.Axe)) return;

		if (!this.getContainer().hasSkill("actives.hd_bearded_blade"))
		{
			_item.addSkill(::Reforged.new("scripts/skills/actives/hd_bearded_blade_skill", function(o)
			{
				o.m.MaxRange = _item.getRangeMax();
			}));
		}
	}

	function onRemoved()
	{
		if (!this.m.IsSerialized) return;

		local actor = this.getContainer().getActor();
		local equippedItem = actor.getMainhandItem();
		if (equippedItem != null && equippedItem.isItemType(::Const.Items.ItemType.Weapon) && equippedItem.isWeaponType(::Const.Items.WeaponType.Axe))
		{
			actor.getItems().unequip(equippedItem);
			actor.getItems().equip(equippedItem);
		}
	}

	function isDisarmAbility( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;
		local id = _skill.getID();
		return id == "actives.disarm" || id == "actives.hd_bearded_blade";
	}

	function onAfterUpdate( _properties )
	{
		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (this.isDisarmAbility(skill))
			{
				skill.m.FatigueCostMult *= this.m.FatigueCostMult;
			}
		}
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill == null || !_skill.isActive()) return;

		if (this.isDisarmAbility(_skill))
		{
			_properties.MeleeSkill += this.m.DisarmHitChanceBonus;
		}

		if (this.isAxeOrCleaverSkill(_skill) && this.isUnarmedTarget(_targetEntity))
		{
			_properties.DamageAgainstMult[::Const.BodyPart.Body] += this.m.UnarmedCritDamagePct;
		}
	}

	function onGetHitFactors( _skill, _targetTile, _tooltip )
	{
		if (_skill == null || !_skill.isActive()) return;

		if (this.isDisarmAbility(_skill))
		{
			_tooltip.push({
				icon = "ui/tooltips/positive.png",
				text = ::MSU.Text.colorizeValue(this.m.DisarmHitChanceBonus, {AddSign = true, AddPercent = true}) + " " + this.getName(),
			});
		}

		if (_targetTile != null && _targetTile.IsOccupiedByActor && this.isAxeOrCleaverSkill(_skill) && this.isUnarmedTarget(_targetTile.getEntity()))
		{
			_tooltip.push({
				icon = this.getIconColored(),
				text = this.getName(),
			});
		}
	}

	function onQueryTooltip( _skill, _tooltip )
	{
		if (this.isDisarmAbility(_skill))
		{
			_tooltip.push({
				id = 100,
				type = "text",
				icon = "ui/icons/hitchance.png",
				text = "Has " + ::MSU.Text.colorizeValue(this.m.DisarmHitChanceBonus, {AddSign = true, AddPercent = true}) + ::Reforged.Mod.Tooltips.parseString(" [chance to hit|Concept.Hitchance]"),
			});
		}
	}

	function isAxeOrCleaverSkill( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;
		local item = _skill.getItem();
		if (::MSU.isNull(item) || !item.isItemType(::Const.Items.ItemType.Weapon)) return false;
		return item.isWeaponType(::Const.Items.WeaponType.Axe) || item.isWeaponType(::Const.Items.WeaponType.Cleaver);
	}

	function isUnarmedTarget( _target )
	{
		if (::MSU.isNull(_target)) return false;
		return _target.HD_isUnarmed();
	}
});
