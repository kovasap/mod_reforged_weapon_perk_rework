// =========================================================================================
// Axe Perks Rework (pg.rf_axe)
// =========================================================================================
//   - Perk 1 (T2): Dismantle (perk.rf_dismantle) — Shields & Disarming
//       * +100% Shield Damage (from Dismantle)
//       * Split Shield applies Dazed for 1 turn (from Axe Mastery)
//       * Unlock Bearded Blade (from Axe Mastery)
//   - Perk 2 (T6): Dismemberment (perk.rf_dismemberment) — Armor Damage & Carnage
//       * +20% Armor Damage (moved from Dismantle)
//       * Lowest injury upgraded to highest threshold (from Dismemberment)
//       * +20% chance to hit the body part with the most temporary injuries (from Dismemberment)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_dismantle", function(q)
{
	// Armor damage bonus moved to Dismemberment
	q.m.ArmorDamagePct = 0.0;

	q.onAdded = @(__original) function()
	{
		__original();
		local weapon = this.getContainer().getActor().getMainhandItem();
		if (weapon != null) this.onEquip(weapon);
	}

	q.onRemoved = @(__original) function()
	{
		__original();
		if (!this.m.IsSerialized) return;
		local actor = this.getContainer().getActor();
		local equippedItem = actor.getMainhandItem();
		if (equippedItem != null)
		{
			actor.getItems().unequip(equippedItem);
			actor.getItems().equip(equippedItem);
		}
	}

	q.onEquip = @(__original) function( _item )
	{
		__original(_item);
		if (_item.isItemType(::Const.Items.ItemType.Weapon) && _item.isWeaponType(::Const.Items.WeaponType.Axe))
		{
			_item.addSkill(::Reforged.new("scripts/skills/actives/hd_bearded_blade_skill", function(o)
			{
				o.m.MaxRange = _item.getRangeMax();
			}));
		}
	}

	q.onAnySkillExecuted = @(__original) function( _skill, _targetTile, _targetEntity, _forFree )
	{
		__original(_skill, _targetTile, _targetEntity, _forFree);
		if (_skill.getID() == "actives.split_shield" && !::MSU.isNull(_targetEntity) && !_targetEntity.getCurrentProperties().IsImmuneToDaze && !_targetEntity.getSkills().hasSkill("effects.dazed"))
		{
			local effect = ::new("scripts/skills/effects/dazed_effect");
			_targetEntity.getSkills().add(effect);
			effect.setTurns(1);
			local actor = this.getContainer().getActor();
			if (!actor.isHiddenToPlayer() && _targetEntity.getTile().IsVisibleForPlayer)
			{
				::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " struck " + ::Const.UI.getColorizedEntityName(_targetEntity) + "\'s shield, leaving them dazed");
			}
		}
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_dismemberment", function(q)
{
	q.m.ArmorDamagePct <- 0.20;

	q.onAnySkillUsed = @(__original) function( _skill, _targetEntity, _properties )
	{
		__original(_skill, _targetEntity, _properties);

		if (this.isSkillValid(_skill))
		{
			_properties.DamageArmorMult += this.m.ArmorDamagePct;
		}
	}
});
