//Author Jake Chanenson / 17 July 2019

#ifndef GUI_SUBSCRIBER_H
#define GUI_SUBSCRIBER_H

#include <ros/ros.h>
#include <ros/console.h>
#include "rosbag/bag.h"
#include <rosbag/view.h>
#include <ros/node_handle.h>
#include "dcc_main/dcc_gui_info.h"

#include <string>
#include <float.h>
#include <iostream>
#include <vector>
#include <cmath>
#include <fstream>
#include <iterator>
#include <string>
#include <time.h>

#include <boost/foreach.hpp>
#include <visualization_msgs/Marker.h>
#include <geometry_msgs/TransformStamped.h>

#include <common_msgs/ReferenceState.h>
#include <common_msgs/CurrentState.h>

typedef common_msgs::ReferenceState TrajRef;
void drone_sub_callback(const common_msgs::CurrentState::ConstPtr &msg);

class GUISUB
{
public:
  GUISUB();
  ~GUISUB();

  void init(ros::NodeHandle &n);//TODO IS THIS NEEDED?
  void GUIGrabber(const dcc_main::dcc_gui_info::ConstPtr& msg);
  void startRecording();
  void writeToTextFiles();
  void land();
  TrajRef landPrtcl(const ros::Duration &cur_time);
  void takeOff();
  void stopRecording();
  void playback(bool inf_pub_flag);
  void gesturePlayback();
  void visualizerPlayback();


private:
  ros::NodeHandle nh;
  ros::Subscriber drone_sub;
  ros::Subscriber gui_button_grab;
  ros::Publisher traj_pub;
  ros::Publisher vis_pub;
  visualization_msgs::Marker markers;
  geometry_msgs::Point p;

  std::string gestureFileName;
  std::string visualizerFileName;
  std::string fileNamePlayback;
  std::string participantNumber;
  std::string fileNameVisualizerPlayback;
  std::string fileNameGesturePlayback;

  // int gestureVSize; //size of vector gesture length
  // std::vector<float>temp; //vector that holds the gesture after getting from text to replay gesture
  // std::vector<float>temp2; //vector that holdes the visualizer points
  // std::vector<float> pts;
  // std::vector<float> pts2;
  bool inf_pub_flag = false;
  bool inf_pos_hold_flag = false;
};


#endif /*GUI_SUBSCRIBER_H*/
