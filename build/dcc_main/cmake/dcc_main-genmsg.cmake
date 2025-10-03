# generated from genmsg/cmake/pkg-genmsg.cmake.em

message(STATUS "dcc_main: 1 messages, 0 services")

set(MSG_I_FLAGS "-Idcc_main:/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg;-Icommon_msgs:/home/robot/DCC_Done/fancy_gest/src/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/msg;-Istd_msgs:/opt/ros/melodic/share/std_msgs/cmake/../msg;-Igeometry_msgs:/opt/ros/melodic/share/geometry_msgs/cmake/../msg")

# Find all generators
find_package(gencpp REQUIRED)
find_package(geneus REQUIRED)
find_package(genlisp REQUIRED)
find_package(gennodejs REQUIRED)
find_package(genpy REQUIRED)

add_custom_target(dcc_main_generate_messages ALL)

# verify that message/service dependencies have not changed since configure



get_filename_component(_filename "/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg/dcc_gui_info.msg" NAME_WE)
add_custom_target(_dcc_main_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "dcc_main" "/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg/dcc_gui_info.msg" ""
)

#
#  langs = gencpp;geneus;genlisp;gennodejs;genpy
#

### Section generating for lang: gencpp
### Generating Messages
_generate_msg_cpp(dcc_main
  "/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg/dcc_gui_info.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/dcc_main
)

### Generating Services

### Generating Module File
_generate_module_cpp(dcc_main
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/dcc_main
  "${ALL_GEN_OUTPUT_FILES_cpp}"
)

add_custom_target(dcc_main_generate_messages_cpp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_cpp}
)
add_dependencies(dcc_main_generate_messages dcc_main_generate_messages_cpp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg/dcc_gui_info.msg" NAME_WE)
add_dependencies(dcc_main_generate_messages_cpp _dcc_main_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(dcc_main_gencpp)
add_dependencies(dcc_main_gencpp dcc_main_generate_messages_cpp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS dcc_main_generate_messages_cpp)

### Section generating for lang: geneus
### Generating Messages
_generate_msg_eus(dcc_main
  "/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg/dcc_gui_info.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/dcc_main
)

### Generating Services

### Generating Module File
_generate_module_eus(dcc_main
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/dcc_main
  "${ALL_GEN_OUTPUT_FILES_eus}"
)

add_custom_target(dcc_main_generate_messages_eus
  DEPENDS ${ALL_GEN_OUTPUT_FILES_eus}
)
add_dependencies(dcc_main_generate_messages dcc_main_generate_messages_eus)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg/dcc_gui_info.msg" NAME_WE)
add_dependencies(dcc_main_generate_messages_eus _dcc_main_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(dcc_main_geneus)
add_dependencies(dcc_main_geneus dcc_main_generate_messages_eus)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS dcc_main_generate_messages_eus)

### Section generating for lang: genlisp
### Generating Messages
_generate_msg_lisp(dcc_main
  "/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg/dcc_gui_info.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/dcc_main
)

### Generating Services

### Generating Module File
_generate_module_lisp(dcc_main
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/dcc_main
  "${ALL_GEN_OUTPUT_FILES_lisp}"
)

add_custom_target(dcc_main_generate_messages_lisp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_lisp}
)
add_dependencies(dcc_main_generate_messages dcc_main_generate_messages_lisp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg/dcc_gui_info.msg" NAME_WE)
add_dependencies(dcc_main_generate_messages_lisp _dcc_main_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(dcc_main_genlisp)
add_dependencies(dcc_main_genlisp dcc_main_generate_messages_lisp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS dcc_main_generate_messages_lisp)

### Section generating for lang: gennodejs
### Generating Messages
_generate_msg_nodejs(dcc_main
  "/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg/dcc_gui_info.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/dcc_main
)

### Generating Services

### Generating Module File
_generate_module_nodejs(dcc_main
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/dcc_main
  "${ALL_GEN_OUTPUT_FILES_nodejs}"
)

add_custom_target(dcc_main_generate_messages_nodejs
  DEPENDS ${ALL_GEN_OUTPUT_FILES_nodejs}
)
add_dependencies(dcc_main_generate_messages dcc_main_generate_messages_nodejs)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg/dcc_gui_info.msg" NAME_WE)
add_dependencies(dcc_main_generate_messages_nodejs _dcc_main_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(dcc_main_gennodejs)
add_dependencies(dcc_main_gennodejs dcc_main_generate_messages_nodejs)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS dcc_main_generate_messages_nodejs)

### Section generating for lang: genpy
### Generating Messages
_generate_msg_py(dcc_main
  "/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg/dcc_gui_info.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/dcc_main
)

### Generating Services

### Generating Module File
_generate_module_py(dcc_main
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/dcc_main
  "${ALL_GEN_OUTPUT_FILES_py}"
)

add_custom_target(dcc_main_generate_messages_py
  DEPENDS ${ALL_GEN_OUTPUT_FILES_py}
)
add_dependencies(dcc_main_generate_messages dcc_main_generate_messages_py)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg/dcc_gui_info.msg" NAME_WE)
add_dependencies(dcc_main_generate_messages_py _dcc_main_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(dcc_main_genpy)
add_dependencies(dcc_main_genpy dcc_main_generate_messages_py)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS dcc_main_generate_messages_py)



if(gencpp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/dcc_main)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/dcc_main
    DESTINATION ${gencpp_INSTALL_DIR}
  )
endif()
if(TARGET common_msgs_generate_messages_cpp)
  add_dependencies(dcc_main_generate_messages_cpp common_msgs_generate_messages_cpp)
endif()
if(TARGET std_msgs_generate_messages_cpp)
  add_dependencies(dcc_main_generate_messages_cpp std_msgs_generate_messages_cpp)
endif()

if(geneus_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/dcc_main)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/dcc_main
    DESTINATION ${geneus_INSTALL_DIR}
  )
endif()
if(TARGET common_msgs_generate_messages_eus)
  add_dependencies(dcc_main_generate_messages_eus common_msgs_generate_messages_eus)
endif()
if(TARGET std_msgs_generate_messages_eus)
  add_dependencies(dcc_main_generate_messages_eus std_msgs_generate_messages_eus)
endif()

if(genlisp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/dcc_main)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/dcc_main
    DESTINATION ${genlisp_INSTALL_DIR}
  )
endif()
if(TARGET common_msgs_generate_messages_lisp)
  add_dependencies(dcc_main_generate_messages_lisp common_msgs_generate_messages_lisp)
endif()
if(TARGET std_msgs_generate_messages_lisp)
  add_dependencies(dcc_main_generate_messages_lisp std_msgs_generate_messages_lisp)
endif()

if(gennodejs_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/dcc_main)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/dcc_main
    DESTINATION ${gennodejs_INSTALL_DIR}
  )
endif()
if(TARGET common_msgs_generate_messages_nodejs)
  add_dependencies(dcc_main_generate_messages_nodejs common_msgs_generate_messages_nodejs)
endif()
if(TARGET std_msgs_generate_messages_nodejs)
  add_dependencies(dcc_main_generate_messages_nodejs std_msgs_generate_messages_nodejs)
endif()

if(genpy_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/dcc_main)
  install(CODE "execute_process(COMMAND \"/usr/bin/python2\" -m compileall \"${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/dcc_main\")")
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/dcc_main
    DESTINATION ${genpy_INSTALL_DIR}
  )
endif()
if(TARGET common_msgs_generate_messages_py)
  add_dependencies(dcc_main_generate_messages_py common_msgs_generate_messages_py)
endif()
if(TARGET std_msgs_generate_messages_py)
  add_dependencies(dcc_main_generate_messages_py std_msgs_generate_messages_py)
endif()
