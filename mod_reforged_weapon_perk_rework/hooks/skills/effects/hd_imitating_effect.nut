// =========================================================================================
// Copycat (hd_imitating_effect) Compatibility
// =========================================================================================
// Hardened's Imitating effect checks whether the actor natively unlocked `perk.mastery.*`
// for the imitated weapon type to waive its -10% hitchance penalty. Since weapon masteries
// are removed from weapon perk groups, waive the penalty if the actor has natively unlocked
// at least one perk from that weapon type's perk group.
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/effects/hd_imitating_effect", function(q)
{
	q.getTooltip = @() function()
	{
		local ret = this.skill.getTooltip();

		if (this.m.ChosenWeaponType == null)
		{
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Reforged.Mod.Tooltips.parseString("Your mainhand weapon gains the chosen weapon type"),
			});

			ret.push({
				id = 11,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Reforged.Mod.Tooltips.parseString("Gain all perks from the perk group of the chosen weapon type"),
			});

			ret.push({
				id = 12,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.MissingMasteryHitchanceModifier, {AddSign = true, AddPercent = true}) + " [$ $|Concept.Hitchance], if you have not unlocked any perk from the chosen weapon type"),
			});
		}
		else
		{
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Reforged.Mod.Tooltips.parseString("Your mainhand weapon gains " + ::MSU.Text.colorPositive(this.m.ChosenWeaponTypeName) + " weapon type"),
			});

			local perkTooltipID = 15;
			foreach (perk in this.m.PerksAdded)
			{
				ret.push({
					id = perkTooltipID,
					type = "text",
					icon = ::Reforged.Mod.Tooltips.parseString(::Reforged.NestedTooltips.getNestedPerkImage(perk)),
					text = "Gain " + ::Reforged.Mod.Tooltips.parseString(::Reforged.NestedTooltips.getNestedPerkName(perk)),
				});
				++perkTooltipID;
			}

			if (!this.hasNativeWeaponMasteryForType(this.m.ChosenWeaponType))
			{
				ret.push({
					id = 12,
					type = "text",
					icon = "ui/icons/hitchance.png",
					text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.MissingMasteryHitchanceModifier, {AddSign = true, AddPercent = true}) + " [$ $|Concept.Hitchance], because you have not unlocked any " + ::MSU.Text.colorPositive(this.m.ChosenWeaponTypeName) + " perk"),
				});
			}
		}

		return ret;
	}

	q.hasNativeWeaponMasteryForType = @() function( _weaponType )
	{
		if (_weaponType == null) return false;

		local perkGroup = this.getPerkGroupForWeaponType(_weaponType);
		if (perkGroup == null) return false;

		foreach (row in perkGroup.getTree())
		{
			foreach (perkID in row)
			{
				local skill = this.getContainer().getSkillByID(perkID);
				if (skill != null && skill.isSerialized())
				{
					return true;
				}
			}
		}

		return false;
	}
});
