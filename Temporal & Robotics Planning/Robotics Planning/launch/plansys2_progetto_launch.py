import os

from ament_index_python.packages import get_package_share_directory

from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node


def generate_launch_description():
    example_dir = get_package_share_directory('plansys2_progetto')
    namespace = LaunchConfiguration('namespace')

    declare_namespace_cmd = DeclareLaunchArgument(
        'namespace',
        default_value='',
        description='Namespace')

    plansys2_cmd = IncludeLaunchDescription(
        PythonLaunchDescriptionSource(os.path.join(
            get_package_share_directory('plansys2_bringup'),
            'launch',
            'plansys2_bringup_launch_monolithic.py')),
        launch_arguments={
          'model_file': example_dir + '/pddl/domain_temporal.pddl',
          'namespace': namespace
          }.items())

    spostamento_cmd = Node(
        package='plansys2_progetto',
        executable='spostamento_action_node',
        name='spostamento_action_node',
        namespace=namespace,
        output='screen',
        parameters=[])

    scarica_cmd = Node(
        package='plansys2_progetto',
        executable='scarica_action_node',
        name='scarica_action_node',
        namespace=namespace,
        output='screen',
        parameters=[])

    carica_box_cmd = Node(
        package='plansys2_progetto',
        executable='carica_box_action_node',
        name='carica_box_action_node',
        namespace=namespace,
        output='screen',
        parameters=[])

    carica_contenuto_cmd = Node(
        package='plansys2_progetto',
        executable='carica_contenuto_action_node',
        name='carica_contenuto_action_node',
        namespace=namespace,
        output='screen',
        parameters=[])   
    ld = LaunchDescription()

    ld.add_action(declare_namespace_cmd)

    ld.add_action(plansys2_cmd)

    ld.add_action(spostamento_cmd)
    ld.add_action(scarica_cmd)
    ld.add_action(carica_box_cmd)
    ld.add_action(carica_contenuto_cmd)

    return ld
