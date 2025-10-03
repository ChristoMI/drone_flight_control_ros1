# Install script for directory: /home/robot/DCC_Done/fancy_gest/src/lqr_control/lqr_flight_ctrl_ros/src/common_msgs

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/home/robot/DCC_Done/fancy_gest/install")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "1")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/common_msgs/msg" TYPE FILE FILES
    "/home/robot/DCC_Done/fancy_gest/src/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/msg/asctec_handler/AsctecCommand.msg"
    "/home/robot/DCC_Done/fancy_gest/src/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/msg/asctec_handler/AsctecData.msg"
    "/home/robot/DCC_Done/fancy_gest/src/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/msg/asctec_handler/MotorCommand.msg"
    "/home/robot/DCC_Done/fancy_gest/src/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/msg/trajectory_provider/ReferenceState.msg"
    "/home/robot/DCC_Done/fancy_gest/src/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/msg/trajectory_provider/TrajectoryDebug.msg"
    "/home/robot/DCC_Done/fancy_gest/src/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/msg/lqr_vel_ctrl/CtrlCommand.msg"
    "/home/robot/DCC_Done/fancy_gest/src/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/msg/lqr_vel_ctrl/ControllerDebug.msg"
    "/home/robot/DCC_Done/fancy_gest/src/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/msg/state_manager/CurrentState.msg"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/common_msgs/cmake" TYPE FILE FILES "/home/robot/DCC_Done/fancy_gest/build/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/catkin_generated/installspace/common_msgs-msg-paths.cmake")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include" TYPE DIRECTORY FILES "/home/robot/DCC_Done/fancy_gest/devel/include/common_msgs")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/roseus/ros" TYPE DIRECTORY FILES "/home/robot/DCC_Done/fancy_gest/devel/share/roseus/ros/common_msgs")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/common-lisp/ros" TYPE DIRECTORY FILES "/home/robot/DCC_Done/fancy_gest/devel/share/common-lisp/ros/common_msgs")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/gennodejs/ros" TYPE DIRECTORY FILES "/home/robot/DCC_Done/fancy_gest/devel/share/gennodejs/ros/common_msgs")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  execute_process(COMMAND "/usr/bin/python2" -m compileall "/home/robot/DCC_Done/fancy_gest/devel/lib/python2.7/dist-packages/common_msgs")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/python2.7/dist-packages" TYPE DIRECTORY FILES "/home/robot/DCC_Done/fancy_gest/devel/lib/python2.7/dist-packages/common_msgs")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/pkgconfig" TYPE FILE FILES "/home/robot/DCC_Done/fancy_gest/build/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/catkin_generated/installspace/common_msgs.pc")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/common_msgs/cmake" TYPE FILE FILES "/home/robot/DCC_Done/fancy_gest/build/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/catkin_generated/installspace/common_msgs-msg-extras.cmake")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/common_msgs/cmake" TYPE FILE FILES
    "/home/robot/DCC_Done/fancy_gest/build/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/catkin_generated/installspace/common_msgsConfig.cmake"
    "/home/robot/DCC_Done/fancy_gest/build/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/catkin_generated/installspace/common_msgsConfig-version.cmake"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/common_msgs" TYPE FILE FILES "/home/robot/DCC_Done/fancy_gest/src/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/package.xml")
endif()

