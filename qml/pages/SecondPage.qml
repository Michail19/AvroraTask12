import QtQuick 2.0
import Sailfish.Silica 1.0
import Nemo.DBus 2.0
import Nemo.Notifications 1.0

Page {
    objectName: "SecondPage"
    allowedOrientations: Orientation.All

    // Переменные для хранения результатов
    property string sumResult: "0"
    property string subResult: "0"

    Item {
        DBusAdaptor {
            id: dbuscalc

            service: "org.freedesktop.dbuscalc"
            iface: "org.freedesktop.dbuscalc"
            path: "/org/freedesktop/dbuscalc"

            xml: '<interface name="org.freedesktop.dbuscalc">\n' +
                 '  <method name="sum" />\n' +
                 '  <method name="sub" />\n' +
                 '</interface>'

            function sum(a, b) {
                return a + b
            }

            function sub(a, b) {
                return a - b
            }
        }
    }

    Item {
        DBusInterface {
            id: dbusinter

            service: "org.freedesktop.dbuscalc"
            iface: "org.freedesktop.dbuscalc"
            path: "/org/freedesktop/dbuscalc"

            function sum(a, b) {
                dbusinter.call('sum', [5, 4], function(result) {
                    console.log("Результат сложения: " + result)
                    sumResult = "Сложение: 5 + 4 = " + result
                })
            }

            function sub(a, b) {
                dbusinter.call('sub', [5, 4], function(result) {
                    console.log("Результат вычитания: " + result)
                    subResult = "Вычитание: 5 - 4 = " + result
                })
            }
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: Theme.paddingLarge

        Button {
            text: "Рассчитать"
            onClicked: {
                dbusinter.sum()
                dbusinter.sub()
            }
        }

        Label {
            id: sumLabel
            anchors.horizontalCenter: parent.horizontalCenter
            text: sumResult
            color: Theme.primaryColor
            font.pixelSize: Theme.fontSizeMedium
        }

        Label {
            id: subLabel
            anchors.horizontalCenter: parent.horizontalCenter
            text: subResult
            color: Theme.primaryColor
            font.pixelSize: Theme.fontSizeMedium
        }
    }
}
