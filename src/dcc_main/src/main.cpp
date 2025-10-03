//Author Jake Chanenson / 17 July 2019

#include "main.h"

int main(int argc, char **argv){
  /*Creates the node, passes that node to the gui subscriber
  and initializes the gui subscriber.*/
  ros::init(argc, argv, "dcc_node");
  ros::NodeHandle n;

  GUISUB gui_subscriber;
  gui_subscriber.init(n);

  ros::Rate loop_rate(10);
  while(ros::ok){
    ros::spinOnce();
    loop_rate.sleep();
  }
  return 0;
}
