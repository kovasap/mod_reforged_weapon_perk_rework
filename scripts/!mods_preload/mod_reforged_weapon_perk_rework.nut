// =========================================================================================
// Reforged/Hardened Weapon Perk Rework - Mod Preload & Hook Loader
// =========================================================================================
// Reworks all 12 Reforged/Hardened weapon perk groups around specific weapon abilities and
// cross-weapon shared perks, granting ability-scoped 20% Fatigue reductions and preserving
// Hardened weapon perk mechanics without locking brothers into single weapon categories.
// =========================================================================================

::WeaponPerkRework <- {
	ID = "mod_reforged_weapon_perk_rework",
	Version = "1.0.0",
	Name = "Reforged/Hardened Weapon Perk Rework"
};

::WeaponPerkRework.HooksMod <- ::Hooks.register(::WeaponPerkRework.ID, ::WeaponPerkRework.Version, ::WeaponPerkRework.Name);
::WeaponPerkRework.HooksMod.require([
	"mod_reforged",
	"mod_hardened"
]);

local loadOrder = [
	">msu",
	">mod_modular_vanilla",
	">mod_dynamic_perks",
	">mod_reforged",
	">mod_hardened",
	">mod_balanced_backgrounds"
];

// Class & config hooks: run in QueueBucket.Late after Hardened's Normal and Late hooks
::WeaponPerkRework.HooksMod.queue(loadOrder, function()
{
	::WeaponPerkRework.Mod <- ::MSU.Class.Mod(::WeaponPerkRework.ID, ::WeaponPerkRework.Version, ::WeaponPerkRework.Name);

	// Remove the 20% weapon mastery fatigue cost reduction globally
	::Hardened.Global.WeaponSpecFatigueMult = 1.0;

	::includeFiles(::IO.enumerateFiles("mod_reforged_weapon_perk_rework/config"));
	::includeFiles(::IO.enumerateFiles("mod_reforged_weapon_perk_rework/hooks"));
	::Hooks.registerJS("ui/mods/mod_reforged_weapon_perk_rework/hooks/character_screen_perks_module.js");
}, ::Hooks.QueueBucket.Late);

// Perk group updates: run in QueueBucket.AfterHooks after Hardened's perk_groups.nut
::WeaponPerkRework.HooksMod.queue([">mod_reforged", ">mod_hardened"], function()
{
	::includeFiles(::IO.enumerateFiles("mod_reforged_weapon_perk_rework/hooks_afterhooks"));
}, ::Hooks.QueueBucket.AfterHooks);

// Unified Perk Descriptions updates: run in QueueBucket.FirstWorldInit after Hardened's perks_adjusted.nut
::WeaponPerkRework.HooksMod.queue([">mod_reforged", ">mod_hardened"], function()
{
	::includeFiles(::IO.enumerateFiles("mod_reforged_weapon_perk_rework/hooks_first_world_init"));
}, ::Hooks.QueueBucket.FirstWorldInit);
