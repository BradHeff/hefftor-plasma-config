// HefftorLinux splash screen (look "A  Glow"): the logo in the red-purple-
// blue glow, the name spaced out, and a gradient progress line. ksplash
// sets 'stage' from 1 to 6 while Plasma starts.
import QtQuick

Rectangle {
    id: root
    color: "#292d3e"
    property int stage
    readonly property real s: Math.max(0.6, Math.min(width / 1920, height / 1080))

    onStageChanged: {
        if (stage === 1) { intro.running = true }
    }

    Image {
        anchors.fill: parent
        source: "images/background.png"
        fillMode: Image.PreserveAspectCrop
    }

    Item {
        id: content
        anchors.fill: parent
        opacity: 0

        Image {
            id: logo
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: -70 * root.s
            source: "images/logo.png"
            width: 200 * root.s
            fillMode: Image.PreserveAspectFit
            smooth: true
        }

        Text {
            id: name
            anchors.top: logo.bottom
            anchors.topMargin: 36 * root.s
            anchors.horizontalCenter: parent.horizontalCenter
            text: "HEFFTORLINUX"
            color: "#c3c7d8"
            font.family: "Roboto"
            font.weight: Font.Light
            font.pixelSize: 30 * root.s
            font.letterSpacing: 10 * root.s
        }

        Text {
            anchors.top: name.bottom
            anchors.topMargin: 10 * root.s
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Plasma Tiling"
            color: "#8d92ad"
            font.family: "Roboto"
            font.pixelSize: 18 * root.s
        }

        Rectangle {
            id: track
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 200 * root.s
            width: 280 * root.s
            height: Math.max(3, 4 * root.s)
            radius: height / 2
            color: "#33374b"

            Rectangle {
                height: parent.height
                radius: height / 2
                width: parent.width * Math.min(1, root.stage / 6)
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#ff3d5a" }
                    GradientStop { position: 0.5; color: "#c43ad0" }
                    GradientStop { position: 1.0; color: "#6c63ff" }
                }
                Behavior on width { NumberAnimation { duration: 500; easing.type: Easing.OutCubic } }
            }
        }
    }

    OpacityAnimator {
        id: intro
        target: content
        from: 0
        to: 1
        duration: 700
        easing.type: Easing.InOutQuad
    }
}
