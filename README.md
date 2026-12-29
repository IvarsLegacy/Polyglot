# Polyglot - In-Game Translation Framework

An SKSE plugin for Skyrim SE/AE: mods register with it, and the player switches each mod's language in game.
The switch is in the SKSE Menu Framework (F1 > Polyglot), per mod or for all mods at once.

- Translation files live in `Data\SKSE\Plugins\Polyglot\<Mod>\<LANGUAGE>.txt|.json`.
- The C++ API is one MIT header (`include/PolyglotAPI.h`), with a soft dependency.
- Script-only mods get a Papyrus API (`papyrus/Polyglot.psc`).
- A translation a mod brings itself always wins. With the master switch off, every mod works as without the framework.
- After a switch, a notice names every part that changes only after a restart.

Guide for mod authors: [docs/MOD-AUTHORS.md](docs/MOD-AUTHORS.md). Example client: `example/plugin.cpp`.

License: GPL-3.0 (uses CommonLibSSE-NG). `include/PolyglotAPI.h` and `example/` are MIT.

## Compatibility with Dynamic Translation Framework

Dynamic Translation Framework (DTF) is a different mod with a different job, and the two work side by side.

| | Polyglot | Dynamic Translation Framework |
|---|---|---|
| What it does | Mods ask it for their texts in the language the player picked. It switches per mod, live where the mod can redraw (otherwise it names what needs a restart). | It fills SkyUI/Scaleform `$` keys with text computed at run time, through a hook on the game's Scaleform translator. |
| DLL / plugin name | `Polyglot.dll` / `Polyglot` | `DynamicTranslationFrameworkSE.dll` |
| Folder | `Data\SKSE\Plugins\Polyglot\` | `Data\SKSE\Plugins\DynamicTranslationFramework\` |
| Papyrus script | `Polyglot` | `DynamicTranslationFramework` |
| DLL export / SKSE message / ModEvent | `Polyglot_GetInterface` / `'PGRQ'` to `Polyglot` / `Polyglot_LanguageChanged` | its own provider messages / none |
| Game hooks | **none** | Scaleform translator (vtable) |

No file, folder, script, message or event name is shared, and Polyglot patches nothing in the game. Neither mod replaces the other's texts:

- Polyglot only answers mods that ask it.
- DTF only fills `$` keys in Scaleform menus.

A mod that uses both decides itself which text it shows. Tested together in one game: both loaded, no conflict (see the changelog).

## Credits

- Russian translation of Polyglot's own menu (`RUSSIAN.txt`): [64Saratov](https://github.com/64Saratov), thank you!
- German translation of the menu: LencevioX.
- Russian in the F1 menu needs `EnableCyrillic = true` in `SKSEMenuFramework.ini` (SKSE Menu Framework's own font setting).
