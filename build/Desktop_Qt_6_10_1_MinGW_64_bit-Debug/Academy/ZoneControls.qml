import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

Pane {
    id: root
    property string zoneName

    readonly property color temperatureColor: {
        if (celsius < 10)
            return Qt.color("cyan")
        else if (celsius >= 10 && celsius < 20)
            return Qt.color("cyan")
        else if (celsius >= 20 && celsius < 30)
            return Qt.color("orange")
        else
            return Qt.color("red")
    }

    palette {
            windowText: root.temperatureColor
            dark: root.temperatureColor
        }
    background: Rectangle {
        color: "black"
        opacity: 0.5
    }

    // temperature conversion
    property int celsius: temperatureDial.value
    property int fahrenheit: (celsius * 1.8) + 32

    RowLayout {
        anchors.fill: parent

        spacing: 10

        ColumnLayout {
            spacing: 10
            RowLayout {
                spacing: 10
                CheckBox {
                    id: zoneEnabledCheckBox
                    checked: true
                    text: qsTr("Enable %1").arg(root.zoneName)
                }
                Switch {
                    id: unitsSwitch
                    text: qsTr("°C / °F")
                }
            }
            RowLayout {
                enabled: zoneEnabledCheckBox.checked
                spacing: 10
                Dial {
                    id: temperatureDial
                    from: 0
                    to: 40

                    value: 21 //default temperature

                    stepSize: 1
                    snapMode: Dial.SnapAlways

                    onValueChanged: console.log("dialvalue", value)
                }
            }
        }
        ColumnLayout {
            enabled: zoneEnabledCheckBox.checked
            spacing: 10

            Label {
                text: unitsSwitch.checked ? root.fahrenheit + "°F" : root.celsius + "°C"
                font {
                    weight: Font.ExtraLight
                    pixelSize: 200
                }
                Layout.fillWidth: true
                horizontalAlignment: Qt.AlignRight
                renderType: Text.CurveRendering
            }
            RowLayout {
                spacing: 10
                Slider {
                    id: fanSeedSlider
                    from: 0
                    to: 100
                    Layout.fillWidth: true
                    value: 50

                }
            }
        }
    }

}
