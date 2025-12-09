import QtQuick 2.0
import Sailfish.Silica 1.0
import Nemo.DBus 2.0
import Nemo.Notifications 1.0

Page {
    objectName: "mainPage"
    allowedOrientations: Orientation.All

    Item {
        DBusInterface {
            id: profiled

            service: "org.freedesktop.Notifications"
            iface: "org.freedesktop.Notifications"
            path: "/org/freedesktop/Notifications"
        }

        Component.onCompleted: {
            profiled.call("GetCapabilities", [], function(result) {
                console.log("Got Capabilities: " + result)
            })
        }
    }

    Button {
        anchors.centerIn: parent
        backgroundColor: "#00FFFF"
        color: "#000000"
        Notification {
            id: notif
            appName: "Example App"
            summary: "Notif summary"
            body: "Notif body"
            icon: "icon-s-do-it"
            remoteActions: [
                {
                    "app_name": "Default",
                    "replaces_id": "Do something",
                    "app_icon": "icon-s-do-it",
                    "summary": "org.freedesktop.Notifications",
                    "body": "/example",
                    "actions": "org.freedesktop.Notifications",
                    "hints": "Do something",
                    "expire_timeout": ["argument", 1]
                }
            ]
        }
        text: notif.replacesId ? "ID:" + notif.replacesId : " "
        onClicked: notif.publish()
    }
}
