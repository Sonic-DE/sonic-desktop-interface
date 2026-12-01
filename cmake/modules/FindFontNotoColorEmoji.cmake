# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 SonicDE contributors

# Looks for the Noto Color Emoji font, a runtime dependency of the emoji selector. fontconfig knows
# where the system's fonts are; the common font folders are searched when fc-list isn't installed.

find_program(FontNotoColorEmoji_FC_LIST fc-list)
if(FontNotoColorEmoji_FC_LIST)
    execute_process(COMMAND ${FontNotoColorEmoji_FC_LIST} -f "%{file}\n" "Noto Color Emoji"
        OUTPUT_VARIABLE _noto_emoji_files OUTPUT_STRIP_TRAILING_WHITESPACE ERROR_QUIET)
    string(REPLACE "\n" ";" _noto_emoji_files "${_noto_emoji_files}")
    list(GET _noto_emoji_files 0 _noto_emoji_file)
    if(_noto_emoji_file)
        set(FontNotoColorEmoji_FILE "${_noto_emoji_file}" CACHE FILEPATH "The Noto Color Emoji font")
    endif()
endif()
find_file(FontNotoColorEmoji_FILE NAMES NotoColorEmoji.ttf
    PATHS /usr/share/fonts /usr/local/share/fonts
    PATH_SUFFIXES noto noto-emoji google-noto-emoji noto-color-emoji truetype/noto TTF)

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(FontNotoColorEmoji REQUIRED_VARS FontNotoColorEmoji_FILE)
mark_as_advanced(FontNotoColorEmoji_FC_LIST FontNotoColorEmoji_FILE)
