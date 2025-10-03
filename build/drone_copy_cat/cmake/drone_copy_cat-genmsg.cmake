# generated from genmsg/cmake/pkg-genmsg.cmake.em

message(WARNING "Invoking generate_messages() without having added any message or service file before.
You should either add add_message_files() and/or add_service_files() calls or remove the invocation of generate_messages().")
message(STATUS "drone_copy_cat: 0 messages, 0 services")

set(MSG_I_FLAGS "-Icommon_msgs:/home/robot/DCC_Done/fancy_gest/src/lqr_control/lqr_flight_ctrl_ros/src/common_msgs/msg;-Istd_msgs:/opt/ros/melodic/share/std_msgs/cmake/../msg;-Idcc_main:/home/robot/DCC_Done/fancy_gest/src/dcc_main/msg;-Igeometry_msgs:/opt/ros/melodic/share/geometry_msgs/cmake/../msg")

# Find all generators
find_package(gencpp REQUIRED)
find_package(geneus REQUIRED)
find_package(genlisp REQUIRED)
find_package(gennodejs REQUIRED)
find_package(genpy REQUIRED)

add_custom_target(drone_copy_cat_generate_messages ALL)

# verify that message/service dependencies have not changed since configure



#
#  langs = gencpp;geneus;genlisp;gennodejs;genpy
#

### Section generating for lang: gencpp
### Generating Messages

### Generating Services

### Generating Module File
_generate_module_cpp(drone_copy_cat
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/drone_copy_cat
  "${ALL_GEN_OUTPUT_FILES_cpp}"
)

add_custom_target(drone_copy_cat_generate_messages_cpp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_cpp}
)
add_dependencies(drone_copy_cat_generate_messages drone_copy_cat_generate_messages_cpp)

# add dependencies to all check dependencies targets

# target for backward compatibility
add_custom_target(drone_copy_cat_gencpp)
add_dependencies(drone_copy_cat_gencpp drone_copy_cat_generate_messages_cpp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS drone_copy_cat_generate_messages_cpp)

### Section generating for lang: geneus
### Generating Messages

### Generating Services

### Generating Module File
_generate_module_eus(drone_copy_cat
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/drone_copy_cat
  "${ALL_GEN_OUTPUT_FILES_eus}"
)

add_custom_target(drone_copy_cat_generate_messages_eus
  DEPENDS ${ALL_GEN_OUTPUT_FILES_eus}
)
add_dependencies(drone_copy_cat_generate_messages drone_copy_cat_generate_messages_eus)

# add dependencies to all check dependencies targets

# target for backward compatibility
add_custom_target(drone_copy_cat_geneus)
add_dependencies(drone_copy_cat_geneus drone_copy_cat_generate_messages_eus)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS drone_copy_cat_generate_messages_eus)

### Section generating for lang: genlisp
### Generating Messages

### Generating Services

### Generating Module File
_generate_module_lisp(drone_copy_cat
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/drone_copy_cat
  "${ALL_GEN_OUTPUT_FILES_lisp}"
)

add_custom_target(drone_copy_cat_generate_messages_lisp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_lisp}
)
add_dependencies(drone_copy_cat_generate_messages drone_copy_cat_generate_messages_lisp)

# add dependencies to all check dependencies targets

# target for backward compatibility
add_custom_target(drone_copy_cat_genlisp)
add_dependencies(drone_copy_cat_genlisp drone_copy_cat_generate_messages_lisp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS drone_copy_cat_generate_messages_lisp)

### Section generating for lang: gennodejs
### Generating Messages

### Generating Services

### Generating Module File
_generate_module_nodejs(drone_copy_cat
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/drone_copy_cat
  "${ALL_GEN_OUTPUT_FILES_nodejs}"
)

add_custom_target(drone_copy_cat_generate_messages_nodejs
  DEPENDS ${ALL_GEN_OUTPUT_FILES_nodejs}
)
add_dependencies(drone_copy_cat_generate_messages drone_copy_cat_generate_messages_nodejs)

# add dependencies to all check dependencies targets

# target for backward compatibility
add_custom_target(drone_copy_cat_gennodejs)
add_dependencies(drone_copy_cat_gennodejs drone_copy_cat_generate_messages_nodejs)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS drone_copy_cat_generate_messages_nodejs)

### Section generating for lang: genpy
### Generating Messages

### Generating Services

### Generating Module File
_generate_module_py(drone_copy_cat
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/drone_copy_cat
  "${ALL_GEN_OUTPUT_FILES_py}"
)

add_custom_target(drone_copy_cat_generate_messages_py
  DEPENDS ${ALL_GEN_OUTPUT_FILES_py}
)
add_dependencies(drone_copy_cat_generate_messages drone_copy_cat_generate_messages_py)

# add dependencies to all check dependencies targets

# target for backward compatibility
add_custom_target(drone_copy_cat_genpy)
add_dependencies(drone_copy_cat_genpy drone_copy_cat_generate_messages_py)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS drone_copy_cat_generate_messages_py)



if(gencpp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/drone_copy_cat)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/drone_copy_cat
    DESTINATION ${gencpp_INSTALL_DIR}
  )
endif()
if(TARGET common_msgs_generate_messages_cpp)
  add_dependencies(drone_copy_cat_generate_messages_cpp common_msgs_generate_messages_cpp)
endif()
if(TARGET std_msgs_generate_messages_cpp)
  add_dependencies(drone_copy_cat_generate_messages_cpp std_msgs_generate_messages_cpp)
endif()
if(TARGET dcc_main_generate_messages_cpp)
  add_dependencies(drone_copy_cat_generate_messages_cpp dcc_main_generate_messages_cpp)
endif()

if(geneus_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/drone_copy_cat)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/drone_copy_cat
    DESTINATION ${geneus_INSTALL_DIR}
  )
endif()
if(TARGET common_msgs_generate_messages_eus)
  add_dependencies(drone_copy_cat_generate_messages_eus common_msgs_generate_messages_eus)
endif()
if(TARGET std_msgs_generate_messages_eus)
  add_dependencies(drone_copy_cat_generate_messages_eus std_msgs_generate_messages_eus)
endif()
if(TARGET dcc_main_generate_messages_eus)
  add_dependencies(drone_copy_cat_generate_messages_eus dcc_main_generate_messages_eus)
endif()

if(genlisp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/drone_copy_cat)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/drone_copy_cat
    DESTINATION ${genlisp_INSTALL_DIR}
  )
endif()
if(TARGET common_msgs_generate_messages_lisp)
  add_dependencies(drone_copy_cat_generate_messages_lisp common_msgs_generate_messages_lisp)
endif()
if(TARGET std_msgs_generate_messages_lisp)
  add_dependencies(drone_copy_cat_generate_messages_lisp std_msgs_generate_messages_lisp)
endif()
if(TARGET dcc_main_generate_messages_lisp)
  add_dependencies(drone_copy_cat_generate_messages_lisp dcc_main_generate_messages_lisp)
endif()

if(gennodejs_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/drone_copy_cat)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/drone_copy_cat
    DESTINATION ${gennodejs_INSTALL_DIR}
  )
endif()
if(TARGET common_msgs_generate_messages_nodejs)
  add_dependencies(drone_copy_cat_generate_messages_nodejs common_msgs_generate_messages_nodejs)
endif()
if(TARGET std_msgs_generate_messages_nodejs)
  add_dependencies(drone_copy_cat_generate_messages_nodejs std_msgs_generate_messages_nodejs)
endif()
if(TARGET dcc_main_generate_messages_nodejs)
  add_dependencies(drone_copy_cat_generate_messages_nodejs dcc_main_generate_messages_nodejs)
endif()

if(genpy_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/drone_copy_cat)
  install(CODE "execute_process(COMMAND \"/usr/bin/python2\" -m compileall \"${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/drone_copy_cat\")")
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/drone_copy_cat
    DESTINATION ${genpy_INSTALL_DIR}
  )
endif()
if(TARGET common_msgs_generate_messages_py)
  add_dependencies(drone_copy_cat_generate_messages_py common_msgs_generate_messages_py)
endif()
if(TARGET std_msgs_generate_messages_py)
  add_dependencies(drone_copy_cat_generate_messages_py std_msgs_generate_messages_py)
endif()
if(TARGET dcc_main_generate_messages_py)
  add_dependencies(drone_copy_cat_generate_messages_py dcc_main_generate_messages_py)
endif()
