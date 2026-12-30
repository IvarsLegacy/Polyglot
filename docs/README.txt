Polyglot - In-Game Translation Framework 1.0.3
Copyright (C) 2026 LencevioX

Polyglot.dll and the Papyrus script Polyglot are free software: you can redistribute them and/or modify them under
the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied
warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.

You should have received a copy of the GNU General Public License along with this program (LICENSE.txt).
If not, see https://www.gnu.org/licenses/gpl-3.0.html

Polyglot.dll is built with CommonLibSSE-NG (GPL-3.0), https://github.com/alandtse/CommonLibSSE-NG
Complete source code: https://github.com/IvarsLegacy/Polyglot
The API header PolyglotAPI.h and the example mod in the source are MIT licensed (free to copy into your own mod).
Translation files made by other people keep their own terms.
Polyglot's own menu: German by LencevioX, Russian menu translation by 64Saratov.
Russian in the F1 menu: set EnableCyrillic = true in Data\SKSE\Plugins\SKSEMenuFramework.ini (SKSE Menu Framework's
own setting), otherwise its font has no Cyrillic letters. The MCM page uses Skyrim's own fonts (a Russian game has them).

Requirements: Skyrim SE 1.5.97 or AE 1.6.x (VR and 1.7: untested betas), SKSE64, Address Library for SKSE Plugins,
SKSE Menu Framework (for the F1 menu) and/or SkyUI (for the MCM page) - one of them is enough to switch languages.
Optional: Mod Atlas (Nexus mods/198485) shows an in-game guide to Polyglot.

Polyglot is a framework: it translates only mods that support it and bring translations for it
(for example MCM Replacer, Paths of the Elements, Heartbound, Legende). It does not translate Skyrim itself or other mods.
Usage: F1 > Polyglot > Languages, or the MCM page "Polyglot" (SkyUI, also SkyUI VR). Pick a language for all
supported mods at once or for each one on its own. Both menus show the same settings.
Automatic follows the game's language. The master switch turns the framework off: every mod then works as without it.
After a switch, a notice names every part that changes only after a restart.

Translation files: Data\SKSE\Plugins\Polyglot\<Mod>\<LANGUAGE>.txt or .json
A translation a mod brings itself always wins over a Polyglot file.
Settings: Documents\My Games\Skyrim Special Edition\SKSE\Polyglot\Settings.ini   Log: ...\SKSE\Polyglot.log
Mod authors and translators: see the Mod Author Kit (optional file) or docs\MOD-AUTHORS.md in the source.
