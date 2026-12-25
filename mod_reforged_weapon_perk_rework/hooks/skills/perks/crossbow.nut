// =========================================================================================
// Crossbow & Firearms Perks Rework (pg.rf_crossbow)
// =========================================================================================
//   - Ready to go (perk.rf_steady_brace, T2):
//       * -20% Fatigue cost for Reload (Crossbows & Handgonnes)
//       * Crossbows and Firearms start each battle loaded (including in bag) (Hardened)
//       * Reload with Handgonnes costs -1 AP
//   - Iron Sights (perk.rf_iron_sights, T5):
//       * -20% Fatigue cost for Take Aim, Shoot Bolt, Shoot Heavy Bolt, Fire Handgonne, Ignite
//       * Unlock Take Aim
//       * Gain +1% chance to hit the head for every 3 Initiative you have (Hardened)
//       * Gain +1 Vision if you wear a Helmet with a vision penalty
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_steady_brace", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.8;

	q.create = @(__original) function()
	{
		__original();
		this.m.Order = ::Const.SkillOrder.Any;
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			local id = skill.getID();
			if (id == "actives.reload_bolt" || id == "actives.reload_handgonne")
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
				if (id == "actives.reload_handgonne")
				{
					skill.m.ActionPointCost = ::Math.max(0, skill.m.ActionPointCost - 1);
				}
			}
		}
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_iron_sights", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.8;

	q.create = @(__original) function()
	{
		__original();
		this.m.Order = ::Const.SkillOrder.Any;
	}

	q.onAdded = @(__original) function()
	{
		__original();
		local equippedItem = this.getContainer().getActor().getMainhandItem();
		if (equippedItem != null) this.onEquip(equippedItem);
	}

	q.onEquip = @(__original) function( _item )
	{
		__original(_item);

		if (!_item.isItemType(::Const.Items.ItemType.Weapon)) return;
		if (!_item.isWeaponType(::Const.Items.WeaponType.Crossbow) && !_item.isWeaponType(::Const.Items.WeaponType.Firearm)) return;

		if (!this.getContainer().hasSkill("actives.rf_take_aim"))
		{
			_item.addSkill(::new("scripts/skills/actives/rf_take_aim_skill"));
		}
	}

	q.onRemoved = @(__original) function()
	{
		__original();
		if (!this.m.IsSerialized) return;

		local actor = this.getContainer().getActor();
		local equippedItem = actor.getMainhandItem();
		if (equippedItem != null && equippedItem.isItemType(::Const.Items.ItemType.Weapon) && (equippedItem.isWeaponType(::Const.Items.WeaponType.Crossbow) || equippedItem.isWeaponType(::Const.Items.WeaponType.Firearm)))
		{
			actor.getItems().unequip(equippedItem);
			actor.getItems().equip(equippedItem);
		}
	}

	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		local actor = this.getContainer().getActor();
		local weapon = actor.getMainhandItem();
		if (weapon == null || actor.isDisarmed()) return;
		if (!weapon.isWeaponType(::Const.Items.WeaponType.Crossbow) && !weapon.isWeaponType(::Const.Items.WeaponType.Firearm)) return;

		local headItem = actor.getHeadItem();
		if (headItem != null && headItem.getVision() < 0)
		{
			_properties.Vision += 1;
		}
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			switch (skill.getID())
			{
				case "actives.rf_take_aim":
				case "actives.shoot_bolt":
				case "actives.shoot_stake":
				case "actives.fire_handgonne":
				case "actives.ignite_firelance":
					skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
					break;
			}
		}
	}
});
