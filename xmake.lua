set_xmakever('3.0.1')
-- CommonLibSSE-NG checkout: lib/commonlibsse-ng, or set COMMONLIB_PATH
includes(os.getenv('COMMONLIB_PATH') or 'lib/commonlibsse-ng')

set_project('Polyglot')
set_version('1.0.3')

set_languages('c++23')
set_warnings('allextra')
set_policy('package.requires_lock', true)
set_toolset('msvc', 'ninja')

add_rules('mode.debug', 'mode.releasedbg', 'mode.release')

target('Polyglot')
    add_deps('commonlibsse-ng')
    set_symbols('debug')
    add_rules('commonlibsse-ng.plugin', {
        name        = 'Polyglot',
        author      = 'LencevioX',
        description = 'In-game translation framework: mods register, the player switches each mod\'s language in game.'
    })
    add_files('src/**.cpp')
    add_headerfiles('src/**.h', 'include/**.h')
    add_includedirs('src', 'include')
    set_pcxxheader('src/pch.h')

-- example mod for mod authors (not shipped to players)
target('PolyglotExample')
    add_deps('commonlibsse-ng')
    set_symbols('debug')
    add_rules('commonlibsse-ng.plugin', {
        name        = 'PolyglotExample',
        author      = 'LencevioX',
        description = 'Example client of the Polyglot - In-Game Translation Framework.'
    })
    add_files('example/**.cpp')
    add_headerfiles('example/**.h', 'include/**.h')
    add_includedirs('example', 'include')
    set_pcxxheader('example/pch.h')
