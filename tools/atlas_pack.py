"""Writes the Mod Atlas information pack (in-game guide) data/SKSE/Plugins/SkyrimTutorials/Packs/lenceviox-polyglot.json
and checks it against the Mod Atlas rules. package.ps1 ships the file in the main zip."""
import json
from pathlib import Path

OUT = Path(__file__).resolve().parent.parent / 'data' / 'SKSE' / 'Plugins' / 'SkyrimTutorials' / 'Packs' / 'lenceviox-polyglot.json'
S = 'Polyglot'


def art(id, title, text, group=None, overview=False, tags=None):
    a = {'id': id}
    if overview: a['is_overview'] = True
    a.update({'category': 'Interface & Menus', 'subject': S, 'title': title})
    if group: a['group'] = group
    a['text'] = text.strip()
    if tags: a['tags'] = tags
    return a


PACK = {
    'schema_version': 1, 'id': 'lenceviox-polyglot', 'title': 'Polyglot - In-Game Translation Framework', 'version': '1.0.0',
    'requires_plugin': 'Polyglot.esp', 'documented_mod_version': '1.0.3',
    'articles': [
        art('overview', 'What Polyglot does', """
Polyglot lets you switch the language of your mods while you play, without restarting and without swapping files by hand. Pick a language once and every supported mod follows it, or give each mod a language of its own.

Polyglot is a framework, not a translation of Skyrim. It only changes mods that support it and bring translation files for it, for example MCM Replacer, Paths of the Elements, Heartbound and Legende. Skyrim itself and other mods stay as they are.

If a mod brings its own translation, that one always wins. And with the master switch off, every mod behaves exactly as if Polyglot were not installed.
""", overview=True, tags=['language', 'translation', 'polyglot']),
        art('where', 'Where to change the language', """
You have two ways in, and both show the same settings:
- Press F1 to open SKSE Menu Framework and choose Polyglot > Languages.
- Or open the pause menu, Mod Configuration, and pick the page "Polyglot" (SkyUI's menu, also SkyUI VR).

You only need one of the two menus installed. SKSE Menu Framework gives you the F1 menu, SkyUI gives you the MCM page.
""", group='Switching languages', tags=['f1', 'mcm', 'menu']),
        art('choosing', 'All mods at once, or each mod on its own', """
"All mods" sets one language for every supported mod at once. It also sets each mod's own row to that language.

Under "Each mod" you see every mod that uses Polyglot, with the language it shows now and how many texts its translation has. Change a single row to give that one mod a different language, for example English for one mod and German for everything else.

"Automatic" follows the language your game runs in. A mod without a translation file for your choice simply stays in English.
""", group='Switching languages', tags=['all mods', 'automatic', 'per mod']),
        art('restart', 'What changes right away and what needs a restart', """
Most texts switch the moment you pick a language. A few parts are loaded by the game only at start-up: SkyUI menu texts that use $ keys, texts inside a plugin (ESP) and voice files.

After a switch, Polyglot shows a notice that names every part that changes only after a restart. Everything else has already changed.
""", group='Switching languages', tags=['restart', 'notice']),
        art('russian', 'Russian and other letters in the F1 menu', """
Polyglot's own menu comes in English, German and Russian (Russian by 64Saratov).

The F1 menu of SKSE Menu Framework has no Cyrillic letters by default. To see Russian there, open Data\\SKSE\\Plugins\\SKSEMenuFramework.ini and set EnableCyrillic = true. That is a setting of SKSE Menu Framework itself. The MCM page uses Skyrim's own fonts, so a Russian game shows Russian there already.
""", group='Good to know', tags=['russian', 'cyrillic', 'font']),
        art('files', 'Adding a translation and reloading', """
A translation for a mod is a simple text or JSON file in Data\\SKSE\\Plugins\\Polyglot\\<Mod>\\, named after the language, for example GERMAN.txt. Install it like any other mod.

Changed or added a file while the game is running? Use "Reload files" in the menu and Polyglot reads them again without leaving the game.

The master switch "Translations by this framework" turns everything off: every mod then works as it would without Polyglot.
""", group='Good to know', tags=['translation file', 'reload', 'master switch']),
        art('help', 'If something looks wrong', """
- A mod does not appear in the list: it has not registered with Polyglot and brought no translation files. Only mods that support Polyglot show up.
- A mod shows "(not running)": its own DLL or script is not loaded right now, so its language cannot change.
- A mod stays in English: there is no translation file for the language you picked, or the mod's own translation wins.
- Your settings are kept in Documents\\My Games\\Skyrim Special Edition\\SKSE\\Polyglot\\Settings.ini. The log for bug reports is Polyglot.log in the SKSE folder next to it.
""", group='Good to know', tags=['problem', 'log', 'help']),
    ],
}

if __name__ == '__main__':
    ids = [a['id'] for a in PACK['articles']]
    assert len(ids) == len(set(ids)) and sum(1 for a in PACK['articles'] if a.get('is_overview')) == 1
    assert all(len(a['text'].encode('utf-8')) < 128 * 1024 for a in PACK['articles'])
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(PACK, indent=2, ensure_ascii=False) + '\n', encoding='utf-8')
    json.loads(OUT.read_text(encoding='utf-8'))
    print(OUT.name, len(ids), 'articles,', OUT.stat().st_size, 'bytes')
