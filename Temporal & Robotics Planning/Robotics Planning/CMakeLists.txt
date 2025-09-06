cmake_minimum_required(VERSION 3.8)
project(plansys2_progetto)

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(rclcpp_action REQUIRED)
find_package(plansys2_msgs REQUIRED)
find_package(plansys2_executor REQUIRED)

set(CMAKE_CXX_STANDARD 17)

set(dependencies
    rclcpp
    rclcpp_action
    plansys2_msgs
    plansys2_executor
)

add_executable(spostamento_action_node src/spostamento_action_node.cpp)
ament_target_dependencies(spostamento_action_node ${dependencies})

add_executable(scarica_action_node src/scarica_action_node.cpp)
ament_target_dependencies(scarica_action_node ${dependencies})

add_executable(carica_box_action_node src/carica_box_action_node.cpp)
ament_target_dependencies(carica_box_action_node ${dependencies})

add_executable(carica_contenuto_action_node src/carica_contenuto_action_node.cpp)
ament_target_dependencies(carica_contenuto_action_node ${dependencies})

install(DIRECTORY launch pddl DESTINATION share/${PROJECT_NAME})

install(TARGETS
  spostamento_action_node
  scarica_action_node
  carica_contenuto_action_node
  carica_box_action_node
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION lib/${PROJECT_NAME}
)

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()

  find_package(ament_cmake_gtest REQUIRED)
endif()

ament_export_dependencies(${dependencies})

ament_package()
