#include <QDebug>
#include <QLoggingCategory>
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickWindow>
#include <QSurfaceFormat>

int main(int argc, char *argv[])
{
    qputenv("QSG_RENDER_LOOP", "basic");

    QLoggingCategory::setFilterRules(
        "qt.location.*.debug=true\n"
        "qt.positioning.*.debug=true\n"
        "maplibre.*.debug=true");

    QQuickWindow::setGraphicsApi(QSGRendererInterface::OpenGL);

    const QGuiApplication app(argc, argv);

    qDebug() << "Platform:" << QGuiApplication::platformName();
    qDebug() << "Graphics API:" << QQuickWindow::graphicsApi();

    QQmlApplicationEngine engine;
    qDebug() << "Starting QML Engine.";

    QCoreApplication::addLibraryPath(MAPLIBRE_PLUGIN_PATH);
    engine.addImportPath(MAPLIBRE_QML_PATH);
    qDebug() << "Added MapLibre Paths.";

    engine.load(QUrl(QStringLiteral("qrc:/qt/qml/Meridian/ui/Main.qml")));

    if (engine.rootObjects().isEmpty())
    {
        qDebug() << "Error: No root objects found.";

        const auto errors = engine.outputWarningsToStandardError();
        qDebug() << "QML Loading Failed. See above errors.";
        return -1;
    }

    qDebug() << "Root objects loaded successfully.";

    return app.exec();
}
