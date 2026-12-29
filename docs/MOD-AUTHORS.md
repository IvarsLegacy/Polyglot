# Polyglot - In-Game Translation Framework: guide for mod authors

Players install one framework. Every mod that registers with it gets:

- a language choice in game (F1 > Polyglot or the MCM page "Polyglot", per mod and "All mods")
- translation files in one known place
- a live switch, with no restart for anything your mod can redraw

Your mod keeps working without the framework (soft dependency).

## Translation files

```
Data\SKSE\Plugins\Polyglot\<YourMod>\<LANGUAGE>.txt   (or .json)
```

- **`<YourMod>`**: the name you register with. Use ASCII letters, digits, `_` and `-`.
- **`<LANGUAGE>`**: Skyrim's spelling, such as `GERMAN`, `FRENCH`, `SPANISH`, `ITALIAN`, `POLISH`, `RUSSIAN`, `CHINESE`, `JAPANESE`, `CZECH` or `PORTUGUESE`. Other languages use their English name in upper case.
- **`.txt` format**: `English text<TAB>translation`, one entry per line.
  - The file can be UTF-8 or UTF-16 with a BOM.
  - Write `\n` for a line break.
  - Lines starting with `#` are comments.
- **`.json` format**: one flat object, `{ "English text": "translation" }`.
- **Both files present**: if a language has a `.txt` and a `.json`, the `.txt` wins.
- **Special keys**: `_name` is the language's name in that language (shown in the menu), and `_by` is the translator.
- **Placeholders**:
  - `{0}`, `{name}` and `{he}` must stay, but may move.
  - `%d`, `%s`, `{}` and `{:.1f}` must stay in the same order. A `%` with a space after it ("20 % less") is plain text, and so is every `%` in a text that uses `{}`.
  - In `{his|her}`, translate both words and keep exactly two parts.
  - Pronouns `{he}`, `{him}`, `{his}`, `{himself}` (also capitalised) may be left out or replaced by a gender choice, such as German `{ihn|sie}`. A translation may also add gender choices of its own.
  - The framework skips an entry that breaks these rules and logs it. Translators can check their files beforehand with `check_translations.py`.

Translators ship their file as a small mod of its own, so it survives updates of your mod.

### Start from the German model

`data/SKSE/Plugins/Polyglot/PolyglotExample/GERMAN.txt` is a model file. Copy it, rename it to your language, and replace the lines:

```
# Example Mod - German. A model translation file for Polyglot (see docs\MOD-AUTHORS.md).
_name	Deutsch
_by	Example
Hello from the example mod!	Hallo vom Beispiel-Mod!
Welcome back, {name}.	Willkommen zurück, {name}.
The guard lowers {his|her} spear.	Die Wache senkt {seinen|ihren} Speer.
```

Larger real files that work the same way:

- `Polyglot\Polyglot\GERMAN.txt` (and `RUSSIAN.txt`, by 64Saratov): Polyglot's own F1 menu. Polyglot registers itself as the mod `Polyglot`, so a translation of its menu is an ordinary translation file too.
- `Polyglot\MCMReplacer\GERMAN.txt`: MCM Replacer, with numbers as `{0}` and `{1}`.

Ship a German file with your mod if you can. It is the easiest way to see a missing or broken text in the game.

## C++ (SKSE plugin)

Copy `include/PolyglotAPI.h` into your project. It is MIT licensed.

```cpp
#include "PolyglotAPI.h"

static Polyglot::IV1* g_tf = nullptr;

// main thread: once right after Register, then on every change (also "OFF" = master switch off)
void OnLanguage(const char* mod, const char* language, void*) { ReloadTexts(); RedrawMenus(); }

// in your SKSE message listener
case SKSE::MessagingInterface::kPostLoad:
    if ((g_tf = Polyglot::Get()))   // nullptr: framework not installed -> English / your own way
        g_tf->Register("YourMod", "Your Mod", "MCM page", OnLanguage, nullptr);
    break;

// every text: your own or an external translation first, then the framework, then English
std::string T(const char* english)
{
    if (auto own = MyOwnTranslation(english)) return own;   // e.g. a translation.json your mod always had
    if (g_tf) if (auto t = g_tf->Translate("YourMod", english)) return t;
    return english;
}
```

**Rules**

- Call any function from any thread. Callbacks always come on the main thread.
- Returned pointers stay valid for the whole game session, because the framework never frees a loaded table. Keeping them on worker or render threads is fine.
- `restartParts` (third argument of `Register`): list what of your mod changes only after a restart, comma-separated and in English, for example `"MCM page, item names"`. Typical cases are SkyUI `$` texts from `Interface\Translations`, plugin (ESP) texts, and anything you cannot redraw live. Pass `nullptr` if everything switches live. After a switch the menu shows "Restart required for: Your Mod (MCM page, item names)".
- **An external translation always wins.** If your mod already had its own translation system and the player installed a translation for it, show that one, even when the framework is set to English. You can tell the player why with `g_tf->SetExternalNote("YourMod", "translation.json (Spanish) has priority")`.
- **Web pages (Prisma UI, Magelight UI)**: `g_tf->GetTableJson("YourMod")` gives the whole table as one JSON object. Pass it to your page and look the English text up there. Do this again in the callback.
- **Your own language menu**: use `GetAvailable(mod, ...)`, `GetSetting(mod)` and `SetLanguage(mod, setting)`. With `mod = nullptr` they mean "all mods". `GetRestartParts(mod)` lets you show the restart notice yourself.

## Papyrus (script-only mods)

```papyrus
Event OnInit()
    if SKSE.GetPluginVersion("Polyglot") > 0
        Polyglot.Register("YourMod", "Your Mod", "MCM page")
        RegisterForModEvent("Polyglot_LanguageChanged", "OnTFLanguage")
    endif
EndEvent

Event OnTFLanguage(string eventName, string modName, float numArg, Form sender)
    if modName == "YourMod"
        ; texts changed: rebuild what you show
    endif
EndEvent

string Function T(string english)
    string t = Polyglot.Translate("YourMod", english)   ; "" = no translation
    if t == ""
        return english
    endif
    return t
EndFunction
```

Papyrus strings keep the case of an equal string the game has seen before, so `GetLanguage` may return `"off"` or `"german"`. Compare them with `==`, which ignores case in Papyrus.

Also available: `GetLanguage(mod)`, `SetLanguage(mod, setting)` (`mod = ""` means all mods), `IsEnabled()` and `SetEnabled(bool)`.

## Example

`example/plugin.cpp` (PolyglotExample) is a complete client:

- registers with the framework
- logs its texts on every switch
- shows the lookup order, a `{name}` placeholder and a gender choice

Its translations are in `data/SKSE/Plugins/Polyglot/PolyglotExample/`. The German file is the model described above.

## Settings file

`My Games\Skyrim Special Edition\SKSE\Polyglot\Settings.ini`:

- `Enabled`: the master switch. `0` means every mod works as if the framework were not installed.
- `Default`: the language for every mod that has no choice of its own.
- `[Mods]`: one choice per mod (`AUTO`, `ENGLISH` or a language code).

**AUTO** means the game's language (`sLanguage`) if there is a file for it. Next comes a Chinese or Japanese game detected from its names (at least 30 % Han names or 10 % kana names). Otherwise it is English.
