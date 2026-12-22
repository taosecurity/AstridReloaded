# Astrid Reloaded

Version: 1.0.0
Category: Characters
Also fits: Gameplay
Why: It's a recruitable elite crew member with her own voice and dialogue.

## Short description

Do you need a sassy elite companion? If yes, Astrid is the woman for you! Astrid Reloaded is a rebuild and expansion of Agripnus's original mod, with fixes, expansions, and more.

## Introduction

Astrid Reloaded is a rebuild and expansion of Agripnus's **New Unique Crew - Astrid** (v2.1 "WithLipSync"), released with the author's permission. Astrid was originally built as an AI-voiced elite crew member, and remains that way.

## Features

These are the ways you can hire Astrid, speak with her, and sell her your prisoners.

- **Where to begin.** Astrid is in Paradiso. Speak with her there to hire her. The mod has no menu and no settings.
- **Hiring costs 18,000 credits, the price of the costliest vanilla elite crew.** The Persuade choice, "I can't afford what you're asking. Will you work for less?", is a single check based on your Persuasion skill (40% with none, up to always at rank 4). Win and her price drops to 9,000.
- **With the Taskmaster trait you pay double (36,000, or 18,000 after a won persuasion), as vanilla crew charge Taskmaster players.** You're charged once.
- **Without enough credits, "I can't afford you right now" ends the talk politely.**
- **Once hired, she acts like any other crew member.** She can follow you, or wait, and you can assign her to your ship or to an outpost.
- **Her dialogue menu shows only the topics you haven't discussed yet, in the order her story opens up.** Topics include why she left Ryujin, her methods, her past, her red lines, and her plans for Ryujin.
- **"Let's go back over something you told me."** This option opens a second menu where you can ask her again about five talks you've finished. They are why she left Ryujin, her methods, killing, her past work, and her red lines. Her other talks play once.
- **"I know who you are. Ryujin sent me to kill you..."** This line in the first meeting shows for players who are members of Ryujin Industries.
- **Selling prisoners with Useful Brigs.** With Korodic's **[Useful Brigs](https://www.nexusmods.com/starfield/mods/8139)** installed, her dialogue menu has a new line that appears after you hire her: "I've got prisoners in the brig. Interested?" She buys every prisoner in your ship's brig, of any kind.
- **She pays the higher of the two prices that Useful Brigs' buyers of any prisoner offer, the Crimson Fleet's and the Red Mile's options.** The choice shows how many prisoners you're handing over and what she will pay.
- **Useful Brigs makes the sale itself, as it does at any other guard.** Useful Brigs' mechanic pays you, empties the brig, and ends the conversation. Its payout settings apply to her too.
- **Only prisoners in the brig count.** Someone you've restrained (with Non-Lethal Framework, for example) but haven't sent to the brig can't be sold. With an empty brig, you can only tell her about it.
- **Her dialogue uses Agripnus' original AI voice, plus two new AI-cloned lines.** They are "Prisoners? Now you're speaking my language. Let's see what you've got." and "Pleasure doing business. Don't ask where they end up."
- **It works with the plugin Useful Brigs.esm.** If you only have `Useful Brigs - Free.esm`, the line doesn't show yet, and the log says so.
- **Without Useful Brigs the line never shows and nothing else changes.** Astrid Reloaded doesn't need Useful Brigs and doesn't edit any of its records. The mod finds Useful Brigs while the game is running.

## Settings

None.

## Fixes

Astrid Reloaded fixes and improves these parts of the original mod.

- **Gift dialogue fixed.** Her "I've got your cut from the last job." greeting and gift menu never appeared. They work now, and she has the **Theft** skill that lets crew bring you gifts.
- **New option.** "Anything find its way into your hands?" is now in her main menu. She hands over a waiting gift, or gives you one if the game's gift cooldown has passed.
- **Talks fixed.** The assassin's methods talk never started in the original, two past-work answers jumped to a part of the talk that doesn't exist, her past opened before the talk that unlocks it, and her disguise talk was hidden behind an unrelated question. All of these work in order now.
- **Lip sync.** All 564 voiced files have lip sync (12 were missing).
- **Angry greeting fixed.** She originally used another companion's angry lines and said nothing. Now she uses her own.
- **Two new angry lines.** When she is angry with you she also says "Talk to someone who isn't mad at you. That rules out... well, me." or "Not now. I'm busy deciding whether you're worth the trouble.", besides her six existing angry lines. Both are new AI-cloned recordings of her voice.
- **What makes her angry.** Astrid gets angry only when you try to hurt a child, Marika Boros, or Betty Howser. Attacking Constellation companions or other crew doesn't anger her.
- **Dismiss reworked.** "No need to follow me. Enjoy your personal space." works wherever she's following you, including with Gang's All Here.
- **More variety.** Six of her unused recordings now play in her follow, wait, and gift lines.
- **Subtitle punctuation.** Four of her subtitles had punctuation slips. These included a missing comma in "Attracted to trouble, huh?" and three misplaced commas, in her Paradiso welcome, her "flawless assassin chic" line, and her question about what you saw in her. Only the punctuation changed, so the subtitles still match her voice.
- **Crew skills.** Her original custom Dueling skill (six times melee damage) is removed. She has Concealment 1, Stealth 2, Pistol Certification 1, and Theft 1. This is now similar to vanilla elite crew such as Gideon Aker or Betty Howser.
- **Cleaner plugin.** Paradiso's location record is no longer edited. Her placed reference keeps its Paradiso location. A stray override on Amelia Earhart's crime list is gone. Companion reactions are rebuilt from current game data. Leftover records of the old persuasion are removed. Typos are fixed. The unused `BlueprintShips-Starfield.esm` master is removed.

## Tested game version, potential issues, and help needed

It was built and checked against Starfield 1.16.244 (Steam), and tested in game. Astrid's plugin adds her reactions to 8 vanilla companion-reaction records. Another mod that edits the same records loses its change on those 8 records when Astrid loads after it:

- **The Gang's All Here.** With **The Gang's All Here**, its single-commenter setting is off for those 8 events.
- **Estelle Vincent Companion.** With **Estelle Vincent Companion** (either version), Estelle doesn't react to Arrival, HealCompanion, ShipBoardingOther, and UseStarbornPower.

Either load those mods after `AstridCrew.esm`, such that Astrid makes no comments on those 8 events, or make a small merge patch for your own load order with the `patch` command of [sf-mod-check](https://github.com/taosecurity/sf-mod-check/releases).

## Adding to or removing from a save

These steps add Astrid to a game, remove her, or move you over from the original mod.

- **Adding.** You can add Astrid to a game in progress. Astrid is in Paradiso.
- **Removing.** Dismiss Astrid, remove her from any ship or outpost crew, save the game, exit, and then remove the mod. Otherwise, a crew slot can stay taken by a character who no longer exists.
- **Upgrading from Agripnus's original.** Start a new game. The new plugin is light, so an old save's Astrid doesn't carry over.

## License and permissions

The original is a Nexus mod by Agripnus, re-released here with the author's permission (2025-06-10). Agripnus repeated it publicly on 2026-12-05, in a pinned comment on his [mod page](https://www.nexusmods.com/starfield/mods/8209?tab=posts), where he wrote that Richard "was given full permission to expand the original mod." This mod is free and will never be paid.

The mod's two parts have different terms. Richard's own work is under the MIT License. That covers the scripts, the documents, and the records and changes he added to the plugin. Agripnus's original work isn't under the MIT License. That covers Astrid herself, her story and dialogue, her voice (including the new lines cloned from it), her face, and her models. Agripnus's work stays his and is used here with his permission. The [LICENSE](https://github.com/taosecurity/AstridReloaded/blob/main/LICENSE) file gives the details.

## Credits and thank yous

These people and tools made Astrid Reloaded possible.

- **Agripnus.** Agripnus made [New Unique Crew - Astrid](https://www.nexusmods.com/starfield/mods/8209), including Astrid, her story, and her voice, and gave permission to release this update.
- **The Mutagen team.** The Mutagen team's **[Mutagen](https://github.com/Mutagen-Modding/Mutagen)** and **[Spriggit](https://github.com/Mutagen-Modding/Spriggit)** were used to fix and rebuild the plugin.
- **Korodic.** Korodic made [Useful Brigs](https://www.nexusmods.com/starfield/mods/8139). Astrid's prisoner sale uses its prices and its own sale, so the brig works exactly as Korodic designed it.
- **Sonic1SVK and Audiokinetic.** Her new price line ("I don't come cheap. Eighteen thousand credits."), her two new angry lines ("Talk to someone who isn't mad at you. That rules out... well, me." and "Not now. I'm busy deciding whether you're worth the trouble."), and her two prisoner lines ("Prisoners? Now you're speaking my language. Let's see what you've got." and "Pleasure doing business. Don't ask where they end up.") are **AI voice clones** of her own voice, made with [Starfield Voice Cloner](https://github.com/Sonic1SVK/Starfield-Voice-Cloner) by **Sonic1SVK** and converted with **Audiokinetic's [Wwise](https://www.audiokinetic.com/)**. Every other line is the original recording.
- **Bethesda Game Studios.** Bethesda Game Studios made [Starfield](https://bethesda.net/en/game/starfield) and the [Creation Kit](https://store.steampowered.com/app/2722710/Starfield_Creation_Kit/), whose Papyrus compiler built the scripts.
- **Claude.** **[Claude](https://www.anthropic.com/claude)** (Anthropic's AI model, Claude Opus 5.5, in [Claude Code](https://claude.com/claude-code)) helped program and test the mod.

## Requirements

The mod needs only the base game (`Starfield.esm`). It doesn't need SFSE or any Creation. [Useful Brigs](https://www.nexusmods.com/starfield/mods/8139) is optional: with it, Astrid buys your prisoners.

## Installation

Install Astrid Reloaded with Vortex, MO2, or your mod manager of choice. It replaces the original mod, if you have it. This plugin keeps its name (`AstridCrew.esm`), so remove the original Astrid first. You can also install the mod manually.

## Logging

Astrid Reloaded has no in-game debug switch. As it is built from Agripnus' original, its scripts only write to the Papyrus log. That writes nothing on screen. To report a problem, turn on Papyrus logging. Add these lines to `Documents\My Games\Starfield\StarfieldCustom.ini` and restart the game:

```ini
[Papyrus]
bEnableLogging=1
bEnableTrace=1
bLoadDebugInformation=1
```

The log is `Documents\My Games\Starfield\Logs\Script\Papyrus.0.log`. Astrid Reloaded's lines start with `AstridCrew:`. The prisoner sale's lines start with `AstridCrew: prisoners:`. They say whether Useful Brigs was found when the game loaded, how many prisoners are in the brig with both buyers' prices each time you ask her, and what each sale paid.

Do you need help? Please send me your Papyrus log, your Plugins.txt, and, if you can, your newest save. [Help Richard help you](https://taosecurity.github.io/starfield-help-richard-help-you/) explains how to collect them, with or without my tools.

For additional assistance on PC see [Help Richard Help You](https://taosecurity.github.io/starfield-help-richard-help-you/).

## Building from source

The source is on GitHub at [taosecurity/AstridReloaded](https://github.com/taosecurity/AstridReloaded). The download includes only the compiled scripts.

- `scripts/` holds the Papyrus source of every script the mod adds or changes. No Bethesda script source is included.
- `src/AstridCrew/` is a readable copy of the plugin's records, made from the released plugin by [Spriggit](https://github.com/Mutagen-Modding/Spriggit).

The plugin isn't built from source. Astrid Reloaded is Agripnus's plugin, fixed and expanded in place, so the repo can't rebuild the release zip by itself. The repo's `AGENTS.md` explains how to check that the scripts compile.

## Built with Richard's Public Modding Tools

Richard built this mod using his Public Modding Tools. Learn more about them at [taosecurity.github.io/starfield-pmt-guide](https://taosecurity.github.io/starfield-pmt-guide/), and see his other Starfield modding resources at [taosecurity.github.io](https://taosecurity.github.io/).
