# SPDX-FileCopyrightText: 2025 Tobias Fella <tobias.fella@kde.org>
# SPDX-FileCopyrightText: 2026 Kristen McWilliam <kristen@kde.org>
# SPDX-License-Identifier: BSD-3-Clause

# The keyboard daemon's IPC protocol, installed by sonic-win, for the daemon, the applet and their tests
find_path(SONIC_KEYBOARD_LAYOUT_INCLUDE_DIR SonicKeyboardLayout/KeyboardLayoutIpc.h)
if(NOT SONIC_KEYBOARD_LAYOUT_INCLUDE_DIR)
    message(FATAL_ERROR "SonicKeyboardLayout/KeyboardLayoutIpc.h from sonic-win was not found")
endif()
add_library(keyboardlayout_ipc_protocol INTERFACE)
target_include_directories(keyboardlayout_ipc_protocol INTERFACE ${SONIC_KEYBOARD_LAYOUT_INCLUDE_DIR})
target_link_libraries(keyboardlayout_ipc_protocol
    INTERFACE
        Qt::Core
        Sonic::Ipc
)

ecm_add_qml_module(org.kde.plasma.keyboardlayout_ipc
    URI "org.kde.plasma.keyboardlayout.ipc"
    GENERATE_PLUGIN_SOURCE
    DEPENDENCIES
        QtCore
        QtQuick
)

target_sources(org.kde.plasma.keyboardlayout_ipc PRIVATE
    ipc/KeyboardLayoutSocket.cpp
    ipc/KeyboardLayoutSocket.h
    ${CMAKE_SOURCE_DIR}/sonic_logging_autoinstall.cpp
)
sonic_logging_plugin(org.kde.plasma.keyboardlayout_ipc org.sonicde.desktopinterface.keyboardlayout)

target_include_directories(org.kde.plasma.keyboardlayout_ipc PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/ipc)

target_link_libraries(org.kde.plasma.keyboardlayout_ipc
    PUBLIC
        keyboardlayout_ipc_protocol
        Qt::Qml
        Qt::Network
)

ecm_finalize_qml_module(org.kde.plasma.keyboardlayout_ipc)

plasma_add_applet(org.kde.plasma.keyboardlayout
    QML_SOURCES
        qml/main.qml
        qml/config.qml
        qml/configGeneral.qml
    CPP_SOURCES
        ${CMAKE_SOURCE_DIR}/sonic_logging_autoinstall.cpp
    RESOURCES
        main.xml
    GENERATE_APPLET_CLASS
)
sonic_logging_plugin(org.kde.plasma.keyboardlayout org.sonicde.desktopinterface.keyboardlayout)

add_dependencies(org.kde.plasma.keyboardlayout org.kde.plasma.keyboardlayout_ipc)
