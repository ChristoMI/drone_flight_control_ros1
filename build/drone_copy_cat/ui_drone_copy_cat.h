/********************************************************************************
** Form generated from reading UI file 'drone_copy_cat.ui'
**
** Created by: Qt User Interface Compiler version 5.9.5
**
** WARNING! All changes made in this file will be lost when recompiling UI file!
********************************************************************************/

#ifndef UI_DRONE_COPY_CAT_H
#define UI_DRONE_COPY_CAT_H

#include <QtCore/QVariant>
#include <QtWidgets/QAction>
#include <QtWidgets/QApplication>
#include <QtWidgets/QButtonGroup>
#include <QtWidgets/QHeaderView>
#include <QtWidgets/QLabel>
#include <QtWidgets/QLineEdit>
#include <QtWidgets/QPushButton>
#include <QtWidgets/QWidget>

QT_BEGIN_NAMESPACE

class Ui_DroneCopyCatWidget
{
public:
    QLabel *lblTitle;
    QPushButton *stopRecording;
    QPushButton *playback;
    QPushButton *writeToTextFiles;
    QPushButton *land;
    QLineEdit *fileNamePlayback;
    QLabel *label;
    QLineEdit *gestureFileName;
    QLineEdit *visualizerFileName;
    QLabel *label_2;
    QLabel *label_3;
    QPushButton *startRecording;
    QLabel *feedback;
    QLineEdit *participantNumber;
    QLabel *label_4;
    QPushButton *visualize;
    QLineEdit *fileNameVisualizerPlayback;
    QLabel *label_5;
    QPushButton *takeOff;
    QLabel *label_6;
    QLabel *label_7;
    QLabel *label_8;
    QLabel *label_9;
    QLabel *label_10;
    QLineEdit *fileNameGesturePlayback;
    QPushButton *replay;

    void setupUi(QWidget *DroneCopyCatWidget)
    {
        if (DroneCopyCatWidget->objectName().isEmpty())
            DroneCopyCatWidget->setObjectName(QStringLiteral("DroneCopyCatWidget"));
        DroneCopyCatWidget->resize(900, 671);
        DroneCopyCatWidget->setMinimumSize(QSize(900, 671));
        DroneCopyCatWidget->setMaximumSize(QSize(900, 671));
        DroneCopyCatWidget->setStyleSheet(QLatin1String("QGroupBox {\n"
"    border: 1px solid gray;\n"
"    border-radius: 9px;\n"
"    margin-top: 0.5em;\n"
"}\n"
"\n"
"QGroupBox::title {\n"
"    subcontrol-origin: margin;\n"
"    left: 10px;\n"
"    padding: 0 3px 0 3px;\n"
"}"));
        lblTitle = new QLabel(DroneCopyCatWidget);
        lblTitle->setObjectName(QStringLiteral("lblTitle"));
        lblTitle->setGeometry(QRect(320, 20, 291, 41));
        QFont font;
        font.setFamily(QStringLiteral("Nimbus Mono L"));
        font.setPointSize(20);
        font.setBold(true);
        font.setItalic(true);
        font.setWeight(75);
        lblTitle->setFont(font);
        stopRecording = new QPushButton(DroneCopyCatWidget);
        stopRecording->setObjectName(QStringLiteral("stopRecording"));
        stopRecording->setGeometry(QRect(470, 80, 311, 131));
        QFont font1;
        font1.setPointSize(18);
        stopRecording->setFont(font1);
        playback = new QPushButton(DroneCopyCatWidget);
        playback->setObjectName(QStringLiteral("playback"));
        playback->setGeometry(QRect(480, 370, 191, 81));
        writeToTextFiles = new QPushButton(DroneCopyCatWidget);
        writeToTextFiles->setObjectName(QStringLiteral("writeToTextFiles"));
        writeToTextFiles->setGeometry(QRect(480, 250, 191, 71));
        land = new QPushButton(DroneCopyCatWidget);
        land->setObjectName(QStringLiteral("land"));
        land->setGeometry(QRect(450, 530, 131, 61));
        fileNamePlayback = new QLineEdit(DroneCopyCatWidget);
        fileNamePlayback->setObjectName(QStringLiteral("fileNamePlayback"));
        fileNamePlayback->setGeometry(QRect(280, 390, 171, 31));
        label = new QLabel(DroneCopyCatWidget);
        label->setObjectName(QStringLiteral("label"));
        label->setGeometry(QRect(40, 390, 231, 31));
        gestureFileName = new QLineEdit(DroneCopyCatWidget);
        gestureFileName->setObjectName(QStringLiteral("gestureFileName"));
        gestureFileName->setGeometry(QRect(280, 250, 171, 31));
        visualizerFileName = new QLineEdit(DroneCopyCatWidget);
        visualizerFileName->setObjectName(QStringLiteral("visualizerFileName"));
        visualizerFileName->setGeometry(QRect(280, 300, 171, 31));
        label_2 = new QLabel(DroneCopyCatWidget);
        label_2->setObjectName(QStringLiteral("label_2"));
        label_2->setGeometry(QRect(110, 250, 161, 20));
        label_3 = new QLabel(DroneCopyCatWidget);
        label_3->setObjectName(QStringLiteral("label_3"));
        label_3->setGeometry(QRect(100, 300, 171, 20));
        startRecording = new QPushButton(DroneCopyCatWidget);
        startRecording->setObjectName(QStringLiteral("startRecording"));
        startRecording->setGeometry(QRect(130, 80, 311, 131));
        startRecording->setFont(font1);
        feedback = new QLabel(DroneCopyCatWidget);
        feedback->setObjectName(QStringLiteral("feedback"));
        feedback->setGeometry(QRect(40, 30, 261, 21));
        QFont font2;
        font2.setBold(false);
        font2.setUnderline(true);
        font2.setWeight(50);
        feedback->setFont(font2);
        participantNumber = new QLineEdit(DroneCopyCatWidget);
        participantNumber->setObjectName(QStringLiteral("participantNumber"));
        participantNumber->setGeometry(QRect(730, 30, 113, 27));
        label_4 = new QLabel(DroneCopyCatWidget);
        label_4->setObjectName(QStringLiteral("label_4"));
        label_4->setGeometry(QRect(630, 30, 101, 16));
        visualize = new QPushButton(DroneCopyCatWidget);
        visualize->setObjectName(QStringLiteral("visualize"));
        visualize->setGeometry(QRect(710, 600, 141, 41));
        fileNameVisualizerPlayback = new QLineEdit(DroneCopyCatWidget);
        fileNameVisualizerPlayback->setObjectName(QStringLiteral("fileNameVisualizerPlayback"));
        fileNameVisualizerPlayback->setGeometry(QRect(710, 560, 141, 27));
        label_5 = new QLabel(DroneCopyCatWidget);
        label_5->setObjectName(QStringLiteral("label_5"));
        label_5->setGeometry(QRect(710, 530, 131, 16));
        takeOff = new QPushButton(DroneCopyCatWidget);
        takeOff->setObjectName(QStringLiteral("takeOff"));
        takeOff->setGeometry(QRect(278, 530, 131, 61));
        label_6 = new QLabel(DroneCopyCatWidget);
        label_6->setObjectName(QStringLiteral("label_6"));
        label_6->setGeometry(QRect(710, 480, 131, 21));
        QFont font3;
        font3.setBold(true);
        font3.setWeight(75);
        label_6->setFont(font3);
        label_7 = new QLabel(DroneCopyCatWidget);
        label_7->setObjectName(QStringLiteral("label_7"));
        label_7->setGeometry(QRect(690, 500, 171, 21));
        label_7->setFont(font3);
        label_8 = new QLabel(DroneCopyCatWidget);
        label_8->setObjectName(QStringLiteral("label_8"));
        label_8->setGeometry(QRect(60, 480, 131, 21));
        label_8->setFont(font3);
        label_9 = new QLabel(DroneCopyCatWidget);
        label_9->setObjectName(QStringLiteral("label_9"));
        label_9->setGeometry(QRect(40, 500, 171, 21));
        label_9->setFont(font3);
        label_10 = new QLabel(DroneCopyCatWidget);
        label_10->setObjectName(QStringLiteral("label_10"));
        label_10->setGeometry(QRect(30, 530, 191, 21));
        fileNameGesturePlayback = new QLineEdit(DroneCopyCatWidget);
        fileNameGesturePlayback->setObjectName(QStringLiteral("fileNameGesturePlayback"));
        fileNameGesturePlayback->setGeometry(QRect(60, 560, 141, 27));
        replay = new QPushButton(DroneCopyCatWidget);
        replay->setObjectName(QStringLiteral("replay"));
        replay->setGeometry(QRect(60, 610, 141, 31));

        retranslateUi(DroneCopyCatWidget);

        QMetaObject::connectSlotsByName(DroneCopyCatWidget);
    } // setupUi

    void retranslateUi(QWidget *DroneCopyCatWidget)
    {
        DroneCopyCatWidget->setWindowTitle(QApplication::translate("DroneCopyCatWidget", "Form", Q_NULLPTR));
#ifndef QT_NO_TOOLTIP
        DroneCopyCatWidget->setToolTip(QString());
#endif // QT_NO_TOOLTIP
        lblTitle->setText(QApplication::translate("DroneCopyCatWidget", "Drone Copy Cat", Q_NULLPTR));
        stopRecording->setText(QApplication::translate("DroneCopyCatWidget", "Stop Recording", Q_NULLPTR));
        playback->setText(QApplication::translate("DroneCopyCatWidget", "Playback", Q_NULLPTR));
        writeToTextFiles->setText(QApplication::translate("DroneCopyCatWidget", "write .txt files", Q_NULLPTR));
        land->setText(QApplication::translate("DroneCopyCatWidget", "LAND", Q_NULLPTR));
        label->setText(QApplication::translate("DroneCopyCatWidget", "Input File Name to Playback *.txt:", Q_NULLPTR));
        label_2->setText(QApplication::translate("DroneCopyCatWidget", "Gesture file name *.txt:", Q_NULLPTR));
        label_3->setText(QApplication::translate("DroneCopyCatWidget", "Visualizer file name *.txt:", Q_NULLPTR));
        startRecording->setText(QApplication::translate("DroneCopyCatWidget", "Start Recording", Q_NULLPTR));
        feedback->setText(QApplication::translate("DroneCopyCatWidget", "begin.", Q_NULLPTR));
        label_4->setText(QApplication::translate("DroneCopyCatWidget", "Participant#:", Q_NULLPTR));
        visualize->setText(QApplication::translate("DroneCopyCatWidget", "Visualize", Q_NULLPTR));
        label_5->setText(QApplication::translate("DroneCopyCatWidget", "*.txt to visualize:", Q_NULLPTR));
        takeOff->setText(QApplication::translate("DroneCopyCatWidget", "TAKE OFF", Q_NULLPTR));
        label_6->setText(QApplication::translate("DroneCopyCatWidget", "USE ONLY AFTER ", Q_NULLPTR));
        label_7->setText(QApplication::translate("DroneCopyCatWidget", "DEMO TO PARTICIPANT", Q_NULLPTR));
        label_8->setText(QApplication::translate("DroneCopyCatWidget", "USE ONLY AFTER ", Q_NULLPTR));
        label_9->setText(QApplication::translate("DroneCopyCatWidget", "DEMO TO PARTICIPANT", Q_NULLPTR));
        label_10->setText(QApplication::translate("DroneCopyCatWidget", "*.txt to gesture to playback:", Q_NULLPTR));
        replay->setText(QApplication::translate("DroneCopyCatWidget", "Replay", Q_NULLPTR));
    } // retranslateUi

};

namespace Ui {
    class DroneCopyCatWidget: public Ui_DroneCopyCatWidget {};
} // namespace Ui

QT_END_NAMESPACE

#endif // UI_DRONE_COPY_CAT_H
