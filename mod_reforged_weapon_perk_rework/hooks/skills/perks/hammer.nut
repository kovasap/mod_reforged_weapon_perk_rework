// =========================================================================================
// Hammer Perks Rework (pg.rf_hammer)
// =========================================================================================
//   - Perk 1 (T3): Breakthrough (perk.rf_deep_impact) — Knockback, Stagger & Shatter
//       * Unlock Pummel (from Breakthrough)
//       * Shatter gains +5% Hitchance (from Hammer Mastery)
//       * Shatter knockback chance = Ranged Skill %, +1 tile per 40 Ranged Skill
//       * Shatter stagger chance = Initiative %
//   - Perk 2 (T6): Full Force (perk.rf_rattle) — Devastating Damage & Armor Destruction
//       * Spend all remaining AP on Hammer Attack for +8% Damage & Shield Damage per AP
//         (doubled for one-handed weapons)
//       * 50% of Armor Damage dealt to one body part spreads to the other (from Mastery)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_deep_impact", function(q)
{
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

	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		// In Hardened, IsSpecializedInHammers solely grants Shatter +5% Hitchance
		_properties.IsSpecializedInHammers = true;
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_rattle", function(q)
{
	q.m.ArmorDamageSpreadPct <- 0.5;

	q.onTargetHit = @(__original) function( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		__original(_skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor);

		if (_damageInflictedArmor != 0 && this.m.ArmorDamageSpreadPct != 0 && this.WPR_isHammerActiveSkill(_skill) && _targetEntity.isAlive() && !_targetEntity.isDying())
		{
			local newBodyPart = (_bodyPart == ::Const.BodyPart.Head) ? ::Const.BodyPart.Body : ::Const.BodyPart.Head;
			local armorDamageSpread = ::Math.floor(_damageInflictedArmor * this.m.ArmorDamageSpreadPct);

			local hitInfo = clone ::Const.Tactical.HitInfo;
			hitInfo.DamageArmor = armorDamageSpread;
			hitInfo.BodyPart = newBodyPart;

			// Pass null as skill so armor spread does not double-trigger on-hit effects
			_targetEntity.onDamageReceived(this.getContainer().getActor(), null, hitInfo);
		}
	}

	q.WPR_isHammerActiveSkill <- function( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;

		local skillItem = _skill.getItem();
		if (::MSU.isNull(skillItem)) return false;
		if (!skillItem.isItemType(::Const.Items.ItemType.Weapon)) return false;
		if (!skillItem.isWeaponType(::Const.Items.WeaponType.Hammer)) return false;

		return true;
	}
});
