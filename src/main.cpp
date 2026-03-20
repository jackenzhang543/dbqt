#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <qqml.h>

#include "DragonBonesItem.h"

int main(int argc, char* argv[])
{
    QGuiApplication app(argc, argv);

    qmlRegisterType<DragonBonesItem>("Legend.DragonBones", 1, 0, "DragonBonesItem");

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("Legend.DragonBones", "Main");
    return app.exec();
}
