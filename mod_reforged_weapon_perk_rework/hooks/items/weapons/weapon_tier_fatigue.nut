// =========================================================================================
// Progressive Weapon-Tier Fatigue Cost Reduction Hooks
// =========================================================================================
// Applies the configured tier-based fatigue cost multiplier (T1: 0%, T2: 10%, T3+: 20%) to
// active weapon skills, and displays the reduction in both weapon and ability tooltips.
// Controlled by `::WeaponPerkRework.Config.EnableWeaponTierFatigueReduction`.
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/items/weapons/weapon", function(q)
{
	q.WPR_getWeaponTier <- function()
	{
		// Named and Legendary weapons are always Tier 3+
		if (this.isItemType(::Const.Items.ItemType.Named) || this.isItemType(::Const.Items.ItemType.Legendary))
		{
			return 3;
		}

		// Non-weapon tools (nets, bombs, flasks) stay at Tier 1 (0% reduction)
		if (this.isItemType(::Const.Items.ItemType.Tool))
		{
			return 1;
		}

		local id = this.getID();
		if (id in ::WeaponPerkRework.Config.WeaponTierByID)
		{
			return ::WeaponPerkRework.Config.WeaponTierByID[id];
		}

		// Fallback for unknown/modded weapons based on base value
		if (this.m.Value >= ::WeaponPerkRework.Config.FallbackTier3MinValue) return 3;
		if (this.m.Value >= ::WeaponPerkRework.Config.FallbackTier2MinValue) return 2;
		return 1;
	}

	q.WPR_getFatigueCostMult <- function()
	{
		if (!::WeaponPerkRework.Config.EnableWeaponTierFatigueReduction)
		{
			return 1.0;
		}

		local tier = this.WPR_getWeaponTier();
		local mults = ::WeaponPerkRework.Config.WeaponTierFatigueMult;
		if (tier >= 3) return mults.Tier3;
		if (tier == 2) return mults.Tier2;
		return mults.Tier1;
	}

	q.getTooltip = @(__original) function()
	{
		local ret = __original();

		if (!::WeaponPerkRework.Config.EnableWeaponTierFatigueReduction)
		{
			return ret;
		}

		local mult = this.WPR_getFatigueCostMult();
		if (mult != 1.0)
		{
			local tier = this.WPR_getWeaponTier();
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/fatigue.png",
				text = ::Reforged.Mod.Tooltips.parseString("Weapon skills cost " + ::MSU.Text.colorizeMultWithText(mult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue] (Tier " + tier + ")"),
			});
		}

		return ret;
	}
});

// Apply weapon-tier fatigue multiplier once per skill_container.update() after all skill
// onUpdate/onAfterUpdate hooks have finished, avoiding any double-application across skill
// inheritance chains.
::WeaponPerkRework.HooksMod.hook("scripts/skills/skill_container", function(q)
{
	q.update = @(__original) function()
	{
		if (this.m.IsUpdating || !::WeaponPerkRework.Config.EnableWeaponTierFatigueReduction)
		{
			return __original();
		}

		__original();

		foreach (skill in this.m.Skills)
		{
			if (skill.isGarbage() || !skill.isActive()) continue;

			local item = skill.getItem();
			if (::MSU.isNull(item) || !item.isItemType(::Const.Items.ItemType.Weapon) || !("WPR_getFatigueCostMult" in item)) continue;

			local mult = item.WPR_getFatigueCostMult();
			if (mult != 1.0)
			{
				skill.m.FatigueCostMult *= mult;
			}
		}
	}
});

// Show the weapon-tier fatigue cost reduction explicitly in active weapon ability tooltips
// (the numeric Fatigue cost in getCostString() also automatically reflects the reduction).
::WeaponPerkRework.HooksMod.hookTree("scripts/skills/skill", function(q)
{
	q.getTooltip = @(__original) function()
	{
		local ret = __original();

		if (!::WeaponPerkRework.Config.EnableWeaponTierFatigueReduction) return ret;
		if (!this.isActive() || this.m.FatigueCost <= 0 || this.m.FatigueCostMult <= 0.0) return ret;

		local item = this.getItem();
		if (::MSU.isNull(item) || !item.isItemType(::Const.Items.ItemType.Weapon) || !("WPR_getFatigueCostMult" in item)) return ret;

		local mult = item.WPR_getFatigueCostMult();
		if (mult == 1.0) return ret;

		foreach (entry in ret)
		{
			if ("id" in entry && entry.id == 95 && "icon" in entry && entry.icon == "ui/icons/fatigue.png")
			{
				return ret;
			}
		}

		ret.push({
			id = 95,
			type = "text",
			icon = "ui/icons/fatigue.png",
			text = ::Reforged.Mod.Tooltips.parseString("Costs " + ::MSU.Text.colorizeMultWithText(mult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue] from " + item.getName() + " (Tier " + item.WPR_getWeaponTier() + ")"),
		});

		return ret;
	}
});
