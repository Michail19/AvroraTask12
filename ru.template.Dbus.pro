TARGET = ru.template.Dbus

CONFIG += \
    auroraapp

PKGCONFIG += \

QT += dbus

SOURCES += \
    src/main.cpp \

HEADERS += \

DISTFILES += \
    qml/pages/SecondPage.qml \
    rpm/ru.template.Dbus.spec \

AURORAAPP_ICONS = 86x86 108x108 128x128 172x172

CONFIG += auroraapp_i18n

TRANSLATIONS += \
    translations/ru.template.Dbus.ts \
    translations/ru.template.Dbus-ru.ts \
