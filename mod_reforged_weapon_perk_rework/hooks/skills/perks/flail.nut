// =========================================================================================
// Flail Perks Rework (pg.rf_flail)
// =========================================================================================
//   - Perk 1 (T3): Whirling Death (perk.rf_whirling_death) — Stance & Crowd Threat
//       * Unlock Whirling Death stance (from Whirling Death)
//       * After using a Flail Skill, gain From all Sides (from Flail Mastery)
//   - Perk 2 (T7): Flail Spinner (perk.rf_flail_spinner) — Multi-Target Momentum
//       * Free extra attack on a different enemy within 2 tiles at -50% Damage
//         (unchanged from Hardened; Lash/Hail shield ignore and Pound headshot stun are
//         now intrinsic to the skills)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_whirling_death", function(q)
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
