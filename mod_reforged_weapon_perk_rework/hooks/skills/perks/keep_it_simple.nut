// =========================================================================================
// Keep it Simple Rework (perk.hd_keep_it_simple)
// =========================================================================================
// Grants -15% Fatigue cost and +5% Hitchance with any weapon you do not have Weapon Mastery
// for. Mutually exclusive with Weapon Mastery (perk.wpr_weapon_mastery).
// Replaces both Hardened's original flat stat modifier and Balanced Backgrounds' rework.
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_hd_keep_it_simple", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.85;
	q.m.WPR_HitChanceBonus <- 5;

	q.create = @(__original) function()
	{
		__original();
		this.m.Order = ::Const.SkillOrder.Any;
	}

	// Clear Hardened's flat +10 MAtk/RAtk, -5 MDef/RDef
	q.onUpdate = @() function( _properties )
	{
	}

	q.onAfterUpdate = @() function( _properties )
	{
		if (this.m.WPR_FatigueCostMult == 1.0) return;

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (this.WPR_isSkillEligible(skill))
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}

	q.onAnySkillUsed = @() function( _skill, _targetEntity, _properties )
	{
		if (_skill == null || !_skill.isAttack()) return;
		if (!this.WPR_isSkillEligible(_skill)) return;

		_properties.MeleeSkill += this.m.WPR_HitChanceBonus;
		_properties.RangedSkill += this.m.WPR_HitChanceBonus;
	}

	q.onGetHitFactors = @() function( _skill, _targetTile, _tooltip )
	{
		if (_skill == null || !_skill.isAttack()) return;
		if (_targetTile == null || !_targetTile.IsOccupiedByActor) return;
		if (!this.WPR_isSkillEligible(_skill)) return;

		_tooltip.push({
			icon = "ui/tooltips/positive.png",
			text = ::MSU.Text.colorizeValue(this.m.WPR_HitChanceBonus, {AddSign = true, AddPercent = true}) + " " + this.getName(),
		});
	}

	// Returns true if _skill uses a Weapon item for which this actor does NOT have Weapon Mastery.
	q.WPR_isSkillEligible <- function( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;

		local item = _skill.getItem();
		if (::MSU.isNull(item) && _skill.m.IsWeaponSkill)
		{
			local actor = this.getContainer().getActor();
			if (!::MSU.isNull(actor))
			{
				item = actor.getMainhandItem();
			}
		}

		if (::MSU.isNull(item)) return false;
		if (!item.isItemType(::Const.Items.ItemType.Weapon)) return false;

		return !this.WPR_hasWeaponMasteryForItem(item);
	}

	q.WPR_hasWeaponMasteryForItem <- function( _item )
	{
		local container = this.getContainer();
		if (::MSU.isNull(container)) return false;

		// Universal Weapon Mastery covers all weapons
		if (container.hasSkill("perk.wpr_weapon_mastery")) return true;

		// Also respect legacy weapon-specific masteries (e.g. from origins/backgrounds/other mods)
		foreach (weaponTypeName, weaponType in ::Const.Items.WeaponType)
		{
			if (!_item.isWeaponType(weaponType)) continue;

			local masteryName = weaponTypeName == "Firearm" ? "crossbow" : weaponTypeName.tolower();
			if (container.hasSkill("perk.mastery." + masteryName)) return true;
		}

		return false;
	}
});
