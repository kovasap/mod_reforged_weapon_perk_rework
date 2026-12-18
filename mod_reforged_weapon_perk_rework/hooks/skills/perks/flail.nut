// =========================================================================================
// Flail Perks Rework (pg.rf_flail)
// =========================================================================================
//   - Perk 1 (T3): Whirling Death (perk.rf_whirling_death) — Stance, Shield Bypass & Stuns
//       * Unlock Whirling Death stance (from Whirling Death)
//       * Lash and Hail ignore shields, but not Shieldwall (from Flail Mastery)
//       * Pound has a 50% chance to stun on head hits (from Flail Mastery)
//   - Perk 2 (T7): Flail Spinner (perk.rf_flail_spinner) — Swirling Momentum & Crowds
//       * Free extra attack on a different enemy within 2 tiles at -50% Damage
//       * After using a Flail Skill, gain From all Sides (from Flail Mastery)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_whirling_death", function(q)
{
	q.m.HD_HeadshotStunChanceAdd <- 50;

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
		// In Hardened, IsSpecializedInFlails solely makes Lash/Pole Lash/Hail ignore shield MDef
		_properties.IsSpecializedInFlails = true;
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().m.Skills)
		{
			if (this.WPR_isFlailActiveSkill(skill) && skill.getID() == "actives.pound")
			{
				skill.m.HD_HeadshotStunChance += this.m.HD_HeadshotStunChanceAdd;
			}
		}
	}

	q.WPR_isFlailActiveSkill <- function( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;

		local skillItem = _skill.getItem();
		if (::MSU.isNull(skillItem)) return false;
		if (!skillItem.isItemType(::Const.Items.ItemType.Weapon)) return false;
		if (!skillItem.isWeaponType(::Const.Items.WeaponType.Flail)) return false;

		return true;
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_flail_spinner", function(q)
{
	q.onReallyAfterSkillExecuted = @(__original) function( _skill, _targetTile, _success )
	{
		__original(_skill, _targetTile, _success);

		if (this.WPR_isFlailActiveSkill(_skill))
		{
			this.getContainer().add(::new("scripts/skills/effects/rf_from_all_sides_effect"));
		}
	}

	q.WPR_isFlailActiveSkill <- function( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;

		local skillItem = _skill.getItem();
		if (::MSU.isNull(skillItem)) return false;
		if (!skillItem.isItemType(::Const.Items.ItemType.Weapon)) return false;
		if (!skillItem.isWeaponType(::Const.Items.WeaponType.Flail)) return false;

		return true;
	}
});
