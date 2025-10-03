/****************************************************************************
** Meta object code from reading C++ file 'drone_copy_cat.h'
**
** Created by: The Qt Meta Object Compiler version 67 (Qt 5.9.5)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../src/drone_copy_cat/include/drone_copy_cat.h"
#include <QtCore/qbytearray.h>
#include <QtCore/qmetatype.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'drone_copy_cat.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 67
#error "This file was generated using the moc from 5.9.5. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

QT_BEGIN_MOC_NAMESPACE
QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
struct qt_meta_stringdata_drone_copy_cat__DroneCopyCat_t {
    QByteArrayData data[10];
    char stringdata0[133];
};
#define QT_MOC_LITERAL(idx, ofs, len) \
    Q_STATIC_BYTE_ARRAY_DATA_HEADER_INITIALIZER_WITH_OFFSET(len, \
    qptrdiff(offsetof(qt_meta_stringdata_drone_copy_cat__DroneCopyCat_t, stringdata0) + ofs \
        - idx * sizeof(QByteArrayData)) \
    )
static const qt_meta_stringdata_drone_copy_cat__DroneCopyCat_t qt_meta_stringdata_drone_copy_cat__DroneCopyCat = {
    {
QT_MOC_LITERAL(0, 0, 28), // "drone_copy_cat::DroneCopyCat"
QT_MOC_LITERAL(1, 29, 16), // "writeToTextFiles"
QT_MOC_LITERAL(2, 46, 0), // ""
QT_MOC_LITERAL(3, 47, 13), // "stopRecording"
QT_MOC_LITERAL(4, 61, 8), // "playback"
QT_MOC_LITERAL(5, 70, 4), // "land"
QT_MOC_LITERAL(6, 75, 14), // "startRecording"
QT_MOC_LITERAL(7, 90, 18), // "visualizerPlayback"
QT_MOC_LITERAL(8, 109, 7), // "takeOff"
QT_MOC_LITERAL(9, 117, 15) // "gesturePlayback"

    },
    "drone_copy_cat::DroneCopyCat\0"
    "writeToTextFiles\0\0stopRecording\0"
    "playback\0land\0startRecording\0"
    "visualizerPlayback\0takeOff\0gesturePlayback"
};
#undef QT_MOC_LITERAL

static const uint qt_meta_data_drone_copy_cat__DroneCopyCat[] = {

 // content:
       7,       // revision
       0,       // classname
       0,    0, // classinfo
       8,   14, // methods
       0,    0, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
       0,       // signalCount

 // slots: name, argc, parameters, tag, flags
       1,    0,   54,    2, 0x08 /* Private */,
       3,    0,   55,    2, 0x08 /* Private */,
       4,    0,   56,    2, 0x08 /* Private */,
       5,    0,   57,    2, 0x08 /* Private */,
       6,    0,   58,    2, 0x08 /* Private */,
       7,    0,   59,    2, 0x08 /* Private */,
       8,    0,   60,    2, 0x08 /* Private */,
       9,    0,   61,    2, 0x08 /* Private */,

 // slots: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,

       0        // eod
};

void drone_copy_cat::DroneCopyCat::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    if (_c == QMetaObject::InvokeMetaMethod) {
        DroneCopyCat *_t = static_cast<DroneCopyCat *>(_o);
        Q_UNUSED(_t)
        switch (_id) {
        case 0: _t->writeToTextFiles(); break;
        case 1: _t->stopRecording(); break;
        case 2: _t->playback(); break;
        case 3: _t->land(); break;
        case 4: _t->startRecording(); break;
        case 5: _t->visualizerPlayback(); break;
        case 6: _t->takeOff(); break;
        case 7: _t->gesturePlayback(); break;
        default: ;
        }
    }
    Q_UNUSED(_a);
}

const QMetaObject drone_copy_cat::DroneCopyCat::staticMetaObject = {
    { &rqt_gui_cpp::Plugin::staticMetaObject, qt_meta_stringdata_drone_copy_cat__DroneCopyCat.data,
      qt_meta_data_drone_copy_cat__DroneCopyCat,  qt_static_metacall, nullptr, nullptr}
};


const QMetaObject *drone_copy_cat::DroneCopyCat::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *drone_copy_cat::DroneCopyCat::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_meta_stringdata_drone_copy_cat__DroneCopyCat.stringdata0))
        return static_cast<void*>(this);
    return rqt_gui_cpp::Plugin::qt_metacast(_clname);
}

int drone_copy_cat::DroneCopyCat::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = rqt_gui_cpp::Plugin::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 8)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 8;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 8)
            *reinterpret_cast<int*>(_a[0]) = -1;
        _id -= 8;
    }
    return _id;
}
QT_WARNING_POP
QT_END_MOC_NAMESPACE
