add_definitions(-DTRANSLATION_DOMAIN=\"plasma_applet_org.kde.plasma.taskmanager\")

# The QML reaches both scripts through their qmldir entries. LayoutMetrics reads its importer's items,
# so it must be evaluated per document; TaskTools' .pragma library is past the 128 bytes Qt checks.
set_source_files_properties(qml/code/LayoutMetrics.js qml/code/TaskTools.js PROPERTIES QT_QML_SKIP_QMLDIR_ENTRY FALSE)

plasma_add_applet(org.kde.plasma.taskmanager
    QML_SOURCES
        qml/AudioStream.qml
        qml/ConfigAppearance.qml
        qml/ConfigBehavior.qml
        qml/config.qml
        qml/ContextMenu.qml
        qml/GroupDialog.qml
        qml/GroupExpanderOverlay.qml
        qml/main.qml
        qml/MouseHandler.qml
        qml/PlayerController.qml
        qml/PulseAudio.qml
        qml/ScrollableTextWrapper.qml
        qml/TaskBadgeOverlay.qml
        qml/TaskList.qml
        qml/TaskProgressOverlay.qml
        qml/Task.qml
        qml/ToolTipDelegate.qml
        qml/ToolTipInstance.qml
        qml/ToolTipWindowMouseArea.qml
        qml/code/LayoutMetrics.js
        qml/code/TaskTools.js
    CPP_SOURCES
        backend.cpp
        smartlauncherbackend.cpp
        smartlauncheritem.cpp
        ${CMAKE_SOURCE_DIR}/sonic_logging_autoinstall.cpp
    RESOURCES
        main.xml
    GENERATE_APPLET_CLASS
)
sonic_logging_plugin(org.kde.plasma.taskmanager org.sonicde.desktopinterface.taskmanager)

kconfig_add_kcfg_files(org.kde.plasma.taskmanager ${CMAKE_SOURCE_DIR}/kcms/recentFiles/kactivitymanagerd_plugins_settings.kcfgc)

# FIXME Cleanup no longer used libs.
target_link_libraries(org.kde.plasma.taskmanager PRIVATE
                      Qt::Core
                      Qt::Qml
                      Qt::Quick
                      Plasma::Activities
                      Plasma::ActivitiesStats
                      KF6::ConfigGui
                      KF6::I18n
                      KF6::KIOCore
                      KF6::KIOGui
                      KF6::KIOFileWidgets # KFilePlacesModel
                      KF6::Notifications # KNotificationJobUiDelegate
                      Plasma::Plasma
                      KSysGuard::ProcessCore
                      KF6::Service
                      KF6::WindowSystem
                      PW::LibNotificationManager)
