// HefftorLinux splash screen: the logo on Hefftor-Dark navy with a thin
// purple progress line. ksplash sets 'stage' from 1 to 6 while Plasma starts.
import QtQuick

Rectangle {
    id: root
    color: "#292d3e"
    property int stage

    onStageChanged: {
        if (stage === 2) { intro.running = true }
    }

    Item {
        id: content
        anchors.fill: parent
        opacity: 0

        Image {
            id: logo
            anchors.centerIn: parent
            anchors.verticalCenterOffset: -30
            source: "file:///usr/share/pixmaps/hefftorlinux.svg"
            sourceSize.width: 140
            sourceSize.height: 140
            fillMode: Image.PreserveAspectFit
        }

        Text {
            anchors.top: logo.bottom
            anchors.topMargin: 24
            anchors.horizontalCenter: parent.horizontalCenter
            text: "HefftorLinux"
            color: "#c3c7d8"
            font.pixelSize: 22
            font.family: "Roboto"
        }

        Rectangle {
            id: track
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: parent.height / 6
            width: 220
            height: 4
            radius: 2
            color: "#33374b"

            Rectangle {
                height: parent.height
                radius: 2
                width: parent.width * Math.min(1, root.stage / 6)
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#c43ad0" }
                    GradientStop { position: 1.0; color: "#6c63ff" }
                }
                Behavior on width { NumberAnimation { duration: 400; easing.type: Easing.OutCubic } }
            }
        }
    }

    OpacityAnimator {
        id: intro
        target: content
        from: 0
        to: 1
        duration: 600
        easing.type: Easing.InOutQuad
    }
}
