# README

This mod reworks the Reforged/Hardened weapon perks so that there are 2 instead
of 3.

## Motivation

The presence of 3 weapon perks per weapon category can stifle build diversity,
since bros dedicated to a weapon will usually want to take all 3, leaving less
room for taking other perks.

Also, with 3 perks per weapon, bros feel more "tied to" their weapon, making
equipping another one feel bad.
This is unfortunate because different enemies in the game ask you to use
different weapons against them, and engaging with this by re-equipping your bros
should not feel bad.

Finding named weapons that you have no specialists for also feels bad when
specialists are so specialized.

All of the above points are further exacerbated with hybrid weapons.

## Changes

All weapons now only have 2 perks associated with them, with each perk leaning
into a specific facet of that weapon.

These perks are constructed by taking all the effects from the current Hardened
perks, merging them together into one big pot, then doling them out to the
different perks based on their category.
Effects that don't neatly fit are either added to the weapon by default, or
removed from the game.

Notably, the 20% fatigue cost reduction has been removed from individual weapon
perks and moved onto a single universal Tier 4 **Weapon Mastery** perk available
to all characters, so getting stamina efficiency no longer locks a brother into
one weapon category.

### Baseline Weapon & System Adjustments

- **Universal Weapon Mastery (Tier 4, General)**: Added a new Tier 4 perk in the General perk group (`pg.rf_always_1`, alongside `Student`) available to every brother that reduces Fatigue costs for **all** weapon skills by `20%` (mutually exclusive with `Keep it Simple`).
- **Keep it Simple (Tier 1, Laborer)**: Reworked to grant `-15%` Fatigue cost and `+5%` Hitchance with any weapon you do not have Weapon Mastery for; picking it prevents unlocking `Weapon Mastery`.
- **Optional Weapon-Tier Fatigue Scaling (Off by default)**: Progressive tier-based fatigue reduction (`T1: 0%`, `T2: 10%`, `T3+: 20%`) is also implemented and can be toggled on via `::WeaponPerkRework.Config.EnableWeaponTierFatigueReduction` in `mod_reforged_weapon_perk_rework/config/weapon_tier_fatigue.nut`.
- **Axe — Round Swing**: `+5%` Hitchance (`-10%` instead of `-15%`) is now baseline on the skill.
- **Flail — Lash & Hail**: Ignore shield defense bonuses (but not `Shieldwall`) by default.
- **Flail — Pound**: `50%` chance to apply `Stunned` on head hits is now baseline on the skill.
- **Sword — Split & Swing**: `+10%` Hitchance (`0%` instead of `-10%`) is now baseline on both skills.
- **Sword — Gash**: `50%` lower injury threshold (instead of `33%`) is now baseline on the skill.
- **Weapon Master**: Requires **2** unlocked weapon perks instead of 3.
- **Copycat (`Imitating`)**: Penalty is waived if you have natively unlocked any perk from the imitated weapon's perk group.
- **Ambitions**: `Weapon Mastery`, `Hammer Mastery`, and `Ranged Mastery` ambitions check unlocked weapon perks instead of removed mastery perks.
- **Hardened Bug Fixes**: Fixed inverted `isActiveEntity()` checks on `Long Reach` and `En Garde` so both apply while it is *not* your turn, matching their tooltips.

### New Weapon Perks

| Weapon | Icon | Perk | Tier | Effects |
| --- | :---: | --- | :---: | --- |
| **General (All)** | <img src="docs/perks/general_weapon_mastery.png" width="40" alt="Weapon Mastery"> | **Weapon Mastery** | 4 | • Weapon Skills cost `20%` less Fatigue (applies to all weapons).<br>• Cannot be unlocked if `Keep it Simple` is unlocked. |
| **Axe** | <img src="docs/perks/axe_dismantle.png" width="40" alt="Dismantle"> | **Dismantle** | 2 | • Deal `+100%` Shield Damage.<br>• `Split Shield` applies `Dazed` for 1 turn.<br>• Unlock `Bearded Blade` (disarm). |
| **Axe** | <img src="docs/perks/axe_dismemberment.png" width="40" alt="Dismemberment"> | **Dismemberment** | 6 | • Deal `+20%` Armor Damage.<br>• When inflicting an injury, upgrade from the lowest threshold to an injury with the highest threshold.<br>• `+20%` chance to hit the body part with the most temporary injuries. |
| **Bow** | <img src="docs/perks/bow_target_practice.png" width="40" alt="Target Practice"> | **Target Practice** | 2 | • Bow ranged attacks have `+1` Range.<br>• Attacks are `50%` less likely to hit Cover. |
| **Bow** | <img src="docs/perks/bow_trick_shooter.png" width="40" alt="Trick Shooter"> | **Trick Shooter** | 7 | • Unlock `Arrow to the Knee`.<br>• Unlock `Flaming Arrow`.<br>• `+15%` Hitchance on all Bow skills not yet used this battle. |
| **Cleaver** | <img src="docs/perks/cleaver_mauler.png" width="40" alt="Mauler"> | **Mauler** | 2 | • Once per round during your turn, moving next to an injured enemy recovers `3` AP.<br>• Deal `+50%` Critical Damage when hitting an Unarmed character in the Body. |
| **Cleaver** | <img src="docs/perks/cleaver_sanguinary.png" width="40" alt="Sanguinary"> | **Sanguinary** | 6 | • Non-AoE Cleaver attacks that inflict `Bleeding` inflict `5` additional stacks.<br>• `Disarm` gains `+10%` Hitchance. |
| **Crossbow & Firearms** | <img src="docs/perks/crossbow_ready_to_go.png" width="40" alt="Ready to go"> | **Ready to go** | 2 | • Crossbows and Firearms start each battle loaded (including in bag) if matching ammo is equipped.<br>• `Reload` with Handgonnes costs `-1` AP.<br>• Gain `+1` Vision when wearing a Helmet with a vision penalty. |
| **Crossbow & Firearms** | <img src="docs/perks/crossbow_iron_sights.png" width="40" alt="Iron Sights"> | **Iron Sights** | 5 | • Gain `+1%` chance to hit the head for every `3` Initiative.<br>• Unlock `Take Aim`. |
| **Dagger** | <img src="docs/perks/dagger_between_the_ribs.png" width="40" alt="Between the Ribs"> | **Between the Ribs** | 2 | • Per surrounding ally (except the first): `+10%` Damage, `+10%` Armor Penetration, and `-10%` chance to hit the head.<br>• `Puncture` and `Deathblow` cost `-1` AP. |
| **Dagger** | <img src="docs/perks/dagger_hit_and_run.png" width="40" alt="Hit and Run"> | **Hit and Run** | 7 | • 1-tile Dagger attacks can target enemies up to 2 tiles away, moving 1 tile closer before attacking and returning to your original tile on hit.<br>• Once per round, the first use of an offhand item weighing less than `10` costs `0` AP. |
| **Flail** | <img src="docs/perks/flail_whirling_death.png" width="40" alt="Whirling Death"> | **Whirling Death** | 3 | • Unlock `Whirling Death` stance.<br>• After using any Flail skill, gain `From all Sides`. |
| **Flail** | <img src="docs/perks/flail_spinner.png" width="40" alt="Flail Spinner"> | **Flail Spinner** | 7 | • Attacking with a Flail during your turn performs a free extra attack with the same skill on a different valid enemy within 2 tiles (`-50%` Damage). |
| **Hammer** | <img src="docs/perks/hammer_breakthrough.png" width="40" alt="Breakthrough"> | **Breakthrough** | 3 | • Unlock `Pummel`.<br>• `Shatter` gains `+5%` Hitchance.<br>• `Shatter` knockback chance equals your Ranged Skill (`%`) and knocks back `+1` tile per `40` Ranged Skill.<br>• `Shatter` stagger chance equals your Initiative (`%`). |
| **Hammer** | <img src="docs/perks/hammer_full_force.png" width="40" alt="Full Force"> | **Full Force** | 6 | • Hammer attacks during your turn spend all remaining AP to deal `+8%` Damage and Shield Damage per AP spent (doubled for 1H hammers).<br>• `50%` of Armor Damage dealt to one body part is also dealt to the other body part. |
| **Mace** | <img src="docs/perks/mace_shockwave.png" width="40" alt="Shockwave"> | **Shockwave** | 3 | • `Knock Out` and `Knock Over` have a `100%` chance to stun.<br>• `Strike Down` stuns for `+1` additional turn.<br>• Stunning or killing an enemy applies `Dazed` (1 turn) to all adjacent enemies.<br>• Hitting a `Staggered` character applies `Dazed` (1 turn). |
| **Mace** | <img src="docs/perks/mace_bone_breaker.png" width="40" alt="Bone Breaker"> | **Bone Breaker** | 5 | • Armor Damage dealt counts as additional Hitpoint Damage for the purpose of inflicting injuries. |
| **Polearm** | <img src="docs/perks/polearm_long_reach.png" width="40" alt="Long Reach"> | **Long Reach** | 2 | • Targetable enemies at 2 tiles count as surrounded by you while it is not your turn (disabled while Stunned or Fleeing).<br>• `Hook` and `Repel` gain `+15%` Hitchance. |
| **Polearm** | <img src="docs/perks/polearm_leverage.png" width="40" alt="Leverage"> | **Leverage** | 7 | • Your first Polearm attack each turn costs `-1` AP per adjacent ally.<br>• Gain `Bolster` (1/round positive Morale Check for adjacent allies, promoting at most 1 to Confident). |
| **Spear** | <img src="docs/perks/spear_through_the_gaps.png" width="40" alt="Through the Gaps"> | **Through the Gaps** | 2 | • Attacks against armored targets always target the body part with the lowest armor (no headshot Critical Damage).<br>• `Reach Advantage` grants an additional `+15%` Melee Skill. |
| **Spear** | <img src="docs/perks/spear_flurry.png" width="40" alt="Spear Flurry"> | **Spear Flurry** | 5 | • Spear attacks cost `0` Fatigue.<br>• `Spearwall` can be used while engaged in melee and is no longer disabled when enemies overcome it. |
| **Sword** | <img src="docs/perks/sword_tempo.png" width="40" alt="Tempo"> | **Tempo** | 3 | • Gain `+10%` Initiative per tile moved during your turn until your next turn.<br>• Attacking an enemy whose turn has already started lowers their Initiative by a stacking `15%` (up to `90%`) until their next turn.<br>• Unlock `Passing Step`. |
| **Sword** | <img src="docs/perks/sword_en_garde.png" width="40" alt="En Garde"> | **En Garde** | 7 | • Gain `+10` Melee Skill while it is not your turn.<br>• `Riposte` is no longer removed when hit or counter-attacking.<br>• Recover `1` AP whenever an enemy misses a Melee Attack against you. |
| **Throwable** | <img src="docs/perks/throwable_toolbox.png" width="40" alt="Toolbox"> | **Toolbox** | 2 | • Unlock `+1` bag slot (does not stack with `Weapon Master`).<br>• Once per round, after using a Throwable attack, swapping any item is a free action.<br>• Piercing body hits apply `Took an Arrow to the Knee`; Cutting attacks apply `Overwhelmed`; Blunt headshots apply `Staggered` (or `Stunned` on any hit if already Staggered).<br>• Throwing Spears deal `+100%` Shield Damage. |
| **Throwable** | <img src="docs/perks/throwable_opportunist.png" width="40" alt="Opportunist"> | **Opportunist** | 5 | • Your first Throwable attack each round deals `+30%` Damage.<br>• After moving `3` tiles during your turn, Throwable attacks cost `-5` AP until you throw, wait, or end turn.<br>• Moving costs `-2` Fatigue. |
