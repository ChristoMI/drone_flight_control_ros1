# How to set up the drone_flight_control_ros1 WS on a new computer:
1. Go to ~/drone_flight_control_ros1/src/drone_copy_cat/scripts
2. Turn the drone_copy_cat.py into an executable 
   -`$chmod +x drone_copy_cat.py`
3. Open the .launch file found at ~/drone_flight_control_ros1/src/dcc_main and edit the directory paths
   * Ensure you have your mybags pointed to the correct location
4. Go to ~/drone_flight_control_ros1/src/dcc_main/src
5. Edit gui_subscriber.cpp, change the file read and write paths (/home/<usr>/etc)
6. **Only run $catkin_make when you are at the ~/drone_flight_control_ros1 level**

