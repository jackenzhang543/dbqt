import QtQuick
import QtQuick.Window
import Legend.DragonBones 1.0

Window {
    width: 960
    height: 720
    visible: true
    color: "#202020"
    title: "DragonBones Qt Native"

    DragonBonesItem {
        anchors.fill: parent
        skeletonSource: "qrc:/dragonbones/samples/XingXiang_ske.json"
        atlasSource: "qrc:/dragonbones/samples/XingXiang_tex.json"
        textureSource: "qrc:/dragonbones/samples/XingXiang_tex.png"
        dragonBonesName: "demoDB"
        armatureName: "XingXiang"
        animationName: "GongJi"
        playing: true
        scaleFactor: 1.0
    }
}
