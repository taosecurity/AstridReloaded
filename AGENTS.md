# Astrid Reloaded: notes for AI assistants

1. **Purpose.** Astrid Reloaded is a Starfield mod that adds Astrid, a recruitable elite crew member, to Paradiso. It rebuilds and expands Agripnus's [New Unique Crew - Astrid](https://www.nexusmods.com/starfield/mods/8209), with his permission. This repo holds its source. Players install the built zip from https://www.nexusmods.com/starfield/mods/19040, from Bethesda Creations, or from this repo's Releases page, and don't need anything here. `README.md` describes the mod for players.

2. **Layout.**
   - `scripts/` holds the Papyrus source (`.psc`) of the seven scripts the mod adds or changes. Five are new: `AstridCrimeResponseScript`, `AstridPrisonerScript`, `AstridPrisonerInfoScript`, and the fragments `TIF_CREW_EliteCrew_Astrid_Favor` and `TIF_CREW_EliteCrew_Astrid_Persuade`, which sit on dialogue the mod adds. Two replace Agripnus's fragment scripts: `SF_CREW_EliteCrew_Astrid_Di_0200088F` (dismiss) and `TIF_CREW_EliteCrew_Astrid_020008C9` (hire). No Bethesda script source is included.
   - `src/AstridCrew/` is the Spriggit YAML of the released plugin `AstridCrew.esm`, one file per record. It's for reading and comparing. Nothing builds from it.
   - `sfmod.json` is the [sf-mod-build](https://github.com/taosecurity/sf-mod-build) project file. In this repo it is used only to check that the scripts compile.
   - `LICENSE` says which parts are MIT (Richard's work) and which stay Agripnus's.

   - Some YAML paths are up to 183 characters long. Clone into a short folder, such as `C:\Users\<name>\Documents\GitHub\AstridReloaded`, or Windows' 260-character path limit stops git from writing those files. Running `git config --global core.longpaths true` before cloning also works.

3. **What this repo can't do.** It can't rebuild the release zip. The plugin isn't built from source: it is Agripnus's plugin, fixed and expanded in place. Her voice files, face textures, and models aren't in the repo either. To get the plugin and archives, download the release zip.

4. **Prerequisites for the compile check.** You need Windows, Starfield on Steam with the **Starfield Creation Kit** installed (it provides `Tools\Papyrus Compiler\PapyrusCompiler.exe` and the game's script sources in `Tools\ContentResources.zip`), Git Bash, and [sf-mod-build](https://github.com/taosecurity/sf-mod-build/releases) 0.8.1 or later.

5. **Prove the tools are there.** `sf-mod-build --version` prints its version (0.8.1 or later). `sf-mod-build doctor` lists what it found, including the Papyrus compiler.

6. **Put the plugin in place.** sf-mod-build reads `sfmod.json`, which names the released plugin as `release/AstridCrew.esm`. Unzip `AstridCrew.esm` from the release zip (`AstridReloaded-1.0.0.zip`) into a new `release/` folder in the repo. `release/` is git-ignored.

7. **Check that the scripts compile.** In Git Bash in the repo folder, run `sf-mod-build compile --check-only --out .build/check`. It compiles all seven scripts against the game's script sources and ends with `RESULT: OK, 7 script(s) compile`. The `.pex` files go into `.build/check/Scripts`. It exits 0 when every script compiles. Otherwise it exits non-zero, and the compiler's errors name the script and line. The `--game <folder>` option points it at a game folder that isn't the Steam one.

8. **Reading the records.** Each YAML file in `src/AstridCrew/` is one record, named `<EditorID> - <FormID>_AstridCrew.esm`. The YAML was written by Spriggit with the translation package `Spriggit.Yaml.Starfield` 0.41.1-taosecurity.4 (`src/AstridCrew/spriggit-meta.json`). That is a build of the fork [taosecurity/Spriggit](https://github.com/taosecurity/Spriggit) and isn't on nuget.org. The official 0.41.0 package reads only the first of an NPC's face tint layers, so a round trip with it strips Astrid's makeup. Don't use it to write a plugin from this YAML.

9. **Changing the mod.** Change a script, then rerun the compile check in step 7. The plugin must keep its name (`AstridCrew.esm`) and must not edit vanilla records. Never compile the scripts with `-release`: it strips the `Debug.Trace` lines that write the mod's Papyrus log. Don't commit built files (`.esm`, `.ba2`, `.pex`, zips) or any game files.

10. **Logging.** The mod's scripts write to the Papyrus log, and their lines start with `AstridCrew:`. The README's "Logging" section shows how to enable the log and where it is.

11. **Limits.** The compile check reads the game's files and writes only inside this folder (`.build/`). sf-mod-build also keeps an unpacked copy of the game's script sources in `%LOCALAPPDATA%\sf-mod-build`. Nothing here uploads anything.
