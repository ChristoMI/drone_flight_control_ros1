cmake_minimum_required(VERSION 2.8.3)
project(drone_copy_cat)

if("$ENV{ROS_DISTRO}" STRGREATER "jade")
  set(USE_QT5 true)
else()
  set(USE_QT5 false)
endif()

find_package(catkin REQUIRED COMPONENTS roscpp rqt_gui rqt_gui_cpp image_transport cv_bridge std_msgs
common_msgs
message_generation
geometry_msgs
visualization_msgs)
find_package(OpenCV REQUIRED)


## Generate added messages and services with any dependencies listed here
generate_messages(
  DEPENDENCIES
  common_msgs  std_msgs dcc_main
)


if(${USE_QT5})
  # Autogenerate the MOC files
  set(CMAKE_AUTOMOC ON)
  set(CMAKE_AUTOINC ON)

  # Tell catkin where to look for the moc files
  set(CMAKE_INCLUDE_CURRENT_DIR ON)

  # Get the Qt components
  find_package(Qt5Widgets REQUIRED Core Widgets)
  set(QT_LIBRARIES Qt5::Widgets)
else()
  find_package(Qt4 COMPONENTS QtCore QtGui REQUIRED)
  include(${QT_USE_FILE})
endif()

set(drone_copy_cat_SRCS
  src/drone_copy_cat.cpp
  src/clicklabel.cpp
)

set(drone_copy_cat_HDRS
  include/drone_copy_cat.h
  include/clicklabel.h
)

set(drone_copy_cat_UIS
  resource/drone_copy_cat.ui
)

set(drone_copy_cat_INCLUDE_DIRECTORIES
  include
  ${CMAKE_CURRENT_BINARY_DIR}
)

catkin_package(
  INCLUDE_DIRS ${drone_copy_cat_INCLUDE_DIRECTORIES}
  LIBRARIES ${PROJECT_NAME}
  CATKIN_DEPENDS roscpp rqt_gui rqt_gui_cpp  std_msgs
  common_msgs
  message_runtime
  visualization_msgs
)

if(${USE_QT5})
  qt5_wrap_cpp(drone_copy_cat_MOCS ${drone_copy_cat_HDRS})
  qt5_wrap_ui(drone_copy_cat_UIS_H ${drone_copy_cat_UIS})
  #qt5_add_resources(drone_copy_cat_RESOURCE resource/mc_resources.qrc)
  include_directories(
    ${drone_copy_cat_INCLUDE_DIRECTORIES}
    ${catkin_INCLUDE_DIRS}
    ${Qt5Widgets_INCLUDES}
    ${OpenCV_INCLUDE_DIRS})
  add_definitions(${Qt5Widgets_DEFINITIONS})
else()
  qt4_wrap_cpp(drone_copy_cat_MOCS ${drone_copy_cat_HDRS})
  qt4_wrap_ui(drone_copy_cat_UIS_H ${drone_copy_cat_UIS})
  #qt4_add_resources(drone_copy_cat_RESOURCE resource/mc_resources.qrc)
  include_directories(
    ${drone_copy_cat_INCLUDE_DIRECTORIES}
    ${catkin_INCLUDE_DIRS}
    ${OpenCV_INCLUDE_DIRS})
endif()

add_library(
  ${PROJECT_NAME}
  ${drone_copy_cat_SRCS}
  ${drone_copy_cat_MOCS}
  ${drone_copy_cat_UIS_H}
  ${drone_copy_cat_RESOURCE}
)


if(${USE_QT5})

  target_link_libraries(
    ${PROJECT_NAME}
    ${catkin_LIBRARIES}
    ${QT_QTCORE_LIBRARY}
    ${QT_LIBRARIES}
    ${OpenCV_LIBRARIES})
else()
  target_link_libraries(
    ${PROJECT_NAME}
    ${catkin_LIBRARIES}
    ${QT_QTCORE_LIBRARY}
    ${QT_QTGUI_LIBRARY}
    ${OpenCV_LIBRARIES})
endif()

add_dependencies(${PROJECT_NAME} ${catkin_EXPORTED_TARGETS})

find_package(class_loader)
class_loader_hide_library_symbols(${PROJECT_NAME})

install(FILES plugin.xml
  DESTINATION ${CATKIN_PACKAGE_SHARE_DESTINATION}
)

install(TARGETS ${PROJECT_NAME}
  ARCHIVE DESTINATION ${CATKIN_PACKAGE_LIB_DESTINATION}
  LIBRARY DESTINATION ${CATKIN_PACKAGE_LIB_DESTINATION}
  RUNTIME DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
)

set_target_properties(
  drone_copy_cat
    PROPERTIES
    COMPILE_FLAGS
      "-std=c++11")
