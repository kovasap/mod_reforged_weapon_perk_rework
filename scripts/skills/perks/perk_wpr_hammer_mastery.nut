// =========================================================================================
// Hammer Mastery (Hammer — Tier 3)
// =========================================================================================
//   - -20% Fatigue cost for Pummel, Batter (1H & Polehammer), and Smite
//   - Unlock Pummel
//   - Whenever you hit a Staggered character (with a Hammer attack), apply Dazed for 1 turn
// =========================================================================================

this.perk_wpr_hammer_mastery <- ::inherit("scripts/skills/skill", {
	m = {
		FatigueCostMult = 0.8
	},

	function create()
	{
		this.m.ID = "perk.wpr_hammer_mastery";
		this.m.Name = ::Const.Strings.PerkName.WPR_HammerMastery;
		this.m.Description = ::Const.Strings.PerkDescription.WPR_HammerMastery;
		this.m.Icon = "ui/perks/perk_rf_dent_armor.png";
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
		if (!_item.isWeaponType(::Const.Items.WeaponType.Hammer)) return;

		if (!this.getContainer().hasSkill("actives.rf_pummel"))
		{
			_item.addSkill(::new("scripts/skills/actives/rf_pummel_skill"));
		}
	}

	function onRemoved()
	{
		if (!this.m.IsSerialized) return;

		local actor = this.getContainer().getActor();
		local equippedItem = actor.getMainhandItem();
		if (equippedItem != null && equippedItem.isItemType(::Const.Items.ItemType.Weapon) && equippedItem.isWeaponType(::Const.Items.WeaponType.Hammer))
		{
			actor.getItems().unequip(equippedItem);
			actor.getItems().equip(equippedItem);
		}
	}

	function onAfterUpdate( _properties )
	{
		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			local id = skill.getID();
			if (id == "actives.rf_pummel" || id == "actives.hammer" || id == "actives.batter" || id == "actives.smite")
			{
				skill.m.FatigueCostMult *= this.m.FatigueCostMult;
			}
		}
	}

	function isHammerAttack( _skill )
	{
		if (_skill == null || !_skill.isActive() || !_skill.isAttack()) return false;
		local item = _skill.getItem();
		if (::MSU.isNull(item) || !item.isItemType(::Const.Items.ItemType.Weapon)) return false;
		return item.isWeaponType(::Const.Items.WeaponType.Hammer);
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (!this.isHammerAttack(_skill)) return;
		if (::MSU.isNull(_targetEntity) || !_targetEntity.isAlive() || _targetEntity.isDying()) return;
		if (!_targetEntity.getSkills().hasSkill("effects.staggered")) return;
		if (_targetEntity.getCurrentProperties().IsImmuneToDaze) return;

		local effect = ::new("scripts/skills/effects/dazed_effect");
		_targetEntity.getSkills().add(effect);
		effect.setTurns(1);

		local actor = this.getContainer().getActor();
		if (!actor.isHiddenToPlayer() && _targetEntity.getTile().IsVisibleForPlayer)
		{
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " dazes " + ::Const.UI.getColorizedEntityName(_targetEntity) + " for 1 turn");
		}
	}
});
