// =========================================================================================
// Crossbow & Firearms Perks Rework (pg.rf_crossbow)
// =========================================================================================
//   - Perk 1 (T2): Ready to go (perk.rf_steady_brace) — Readiness, Loading & Handling
//       * Crossbows and Firearms start battle loaded, including in bag (from Ready to go)
//       * Reload with Handgonnes costs -1 AP (from Crossbow Mastery)
//       * Gain +1 Vision if wearing a Helmet with a vision penalty (from Crossbow Mastery)
//   - Perk 2 (T5): Iron Sights (perk.rf_iron_sights) — Aiming & Precision
//       * +1% chance to hit the head per 3 Initiative (from Iron Sights)
//       * Unlock Take Aim (from Crossbow Mastery)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_steady_brace", function(q)
{
	q.m.RequiredWeaponType <- ::Const.Items.WeaponType.Crossbow | ::Const.Items.WeaponType.Firearm;
	q.m.FirearmReloadAPModifier <- -1;

	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		if (this.WPR_isEnabled())
		{
			local helmet = this.getContainer().getActor().getHeadItem();
			if (helmet != null && helmet.m.Vision < 0)
			{
				_properties.Vision += 1;
			}
		}
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		if (!this.WPR_isEnabled()) return;

		if (this.m.FirearmReloadAPModifier != 0)
		{
			foreach (skill in this.getContainer().m.Skills)
			{
				if (skill.getID() == "actives.reload_handgonne")
				{
					skill.m.ActionPointCost += this.m.FirearmReloadAPModifier;
					break;
				}
			}
		}
	}

	q.onEquip = @(__original) function( _item )
	{
		__original(_item);
		if (::Tactical.isActive() && ::Time.getRound() > 0)
		{
			this.getContainer().getActor().updateVisibilityForFaction();
		}
	}

	q.WPR_isEnabled <- function()
	{
		local weapon = this.getContainer().getActor().getMainhandItem();
		if (::MSU.isNull(weapon)) return false;
		if (!weapon.isItemType(::Const.Items.ItemType.Weapon)) return false;
		return weapon.isWeaponType(this.m.RequiredWeaponType);
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_iron_sights", function(q)
{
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
		if (!_item.isItemType(::Const.Items.ItemType.Weapon)) return;
		if (_item.isWeaponType(::Const.Items.WeaponType.Crossbow) || _item.isWeaponType(::Const.Items.WeaponType.Firearm))
		{
			_item.addSkill(::new("scripts/skills/actives/rf_take_aim_skill"));
		}
	}
});
