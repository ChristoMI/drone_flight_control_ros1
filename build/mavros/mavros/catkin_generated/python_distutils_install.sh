#!/bin/sh

if [ -n "$DESTDIR" ] ; then
    case $DESTDIR in
        /*) # ok
            ;;
        *)
            /bin/echo "DESTDIR argument must be absolute... "
            /bin/echo "otherwise python's distutils will bork things."
            exit 1
    esac
fi

echo_and_run() { echo "+ $@" ; "$@" ; }

echo_and_run cd "/home/robot/DCC_Done/fancy_gest/src/mavros/mavros"

# ensure that Python install destination exists
echo_and_run mkdir -p "$DESTDIR/home/robot/DCC_Done/fancy_gest/install/lib/python2.7/dist-packages"

# Note that PYTHONPATH is pulled from the environment to support installing
# into one location when some dependencies were installed in another
# location, #123.
echo_and_run /usr/bin/env \
    PYTHONPATH="/home/robot/DCC_Done/fancy_gest/install/lib/python2.7/dist-packages:/home/robot/DCC_Done/fancy_gest/build/lib/python2.7/dist-packages:$PYTHONPATH" \
    CATKIN_BINARY_DIR="/home/robot/DCC_Done/fancy_gest/build" \
    "/usr/bin/python2" \
    "/home/robot/DCC_Done/fancy_gest/src/mavros/mavros/setup.py" \
     \
    build --build-base "/home/robot/DCC_Done/fancy_gest/build/mavros/mavros" \
    install \
    --root="${DESTDIR-/}" \
    --install-layout=deb --prefix="/home/robot/DCC_Done/fancy_gest/install" --install-scripts="/home/robot/DCC_Done/fancy_gest/install/bin"
