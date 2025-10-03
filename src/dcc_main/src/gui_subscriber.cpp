/*This file has the logic and flight code for DCC*/
//Author Jake Chanenson / 17 July 2019
#include "gui_subscriber.h"

int gestureVSize; //size of vector gesture length
std::vector<float>temp_gest_pts; //vector that holds the gesture after getting from text to replay gesture
std::vector<float>temp_viz_pts; //vector that holdes the visualizer points
std::vector<float> pts;
std::vector<float> viz_pts;
int sample_cntr = 1;

float x;
float y;
float z;
float yaw;
typedef common_msgs::ReferenceState TrajRef;

void drone_sub_callback(const common_msgs::CurrentState::ConstPtr &msg){
/*Records the positio data from the drone. It records a sample of the data
because the calllback is called on a 200 Hz channel and the program publishes
position info at 20 Hz.*/
  //pull in points
  y = msg -> state_vector[0];
  x = msg -> state_vector[1];
  z = msg -> state_vector[2];
  yaw = msg -> state_vector[8];
  sample_cntr++;

  if(sample_cntr == 10){
    //record every 10 b/c repla's update_rate is at 20hz and call back is running at is200hz
    //and counting starts at 1 200hz/20hz = 10

    pts.push_back(x); //for replay
    pts.push_back(y); //for replay
    pts.push_back(z); //for replay
    pts.push_back(yaw); //for replay

    viz_pts.push_back(x); //for visualization
    viz_pts.push_back(y); //for visualization
    viz_pts.push_back(z); //for visualization

    sample_cntr = 1; //reset counter
  }
}

GUISUB::GUISUB(){

}
void GUISUB::init(ros::NodeHandle &n) {
  /*Init for the GUISUB. Grabs the node handle and starts up the various
  publishers and subscribers.*/
  typedef common_msgs::ReferenceState TrajRef;
  nh = n;
  //grabs GUI input from drone_copy_cat
  gui_button_grab = nh.subscribe("/dcc/buttons", 1000, &GUISUB::GUIGrabber, this);
  //publishes to flamewheel
  traj_pub = nh.advertise <TrajRef> ("/reference_state", 100);
  //send markers to rviz using publishers
  vis_pub = nh.advertise<visualization_msgs::Marker>("/dcc/visualization_marker", 0);
  //visualization_msgs::Marker markers; // in header file
  //geometry_msgs::Point p; //in header file
  ros::spin();
}

void GUISUB::GUIGrabber(const dcc_main::dcc_gui_info::ConstPtr& msg){
/*Main function of this file. This is callback is run when the user presses a
buton on the DCC GUI. The information from that button press activates the
various functions of the GUI. Thise functions are all held in this file.*/
  std::string button_toggle = msg -> button;

  gestureFileName = msg -> GestureFileName;
  visualizerFileName = msg -> VisualizerFileName;
  participantNumber = msg -> ParticipantNumber;
  fileNamePlayback = msg -> FileNamePlayback;
  fileNameVisualizerPlayback = msg -> FileNameVisualizerPlayback;
  fileNameGesturePlayback = msg -> FileNameGesturePlayback;

  inf_pub_flag = false;
  inf_pos_hold_flag = false;

  if(button_toggle == "startRecording"){
    startRecording();
  }
  else if(button_toggle == "writeToTextFiles"){
    writeToTextFiles();
  }
  else if(button_toggle == "land"){
    land();
  }
  else if(button_toggle == "takeOff"){
    inf_pub_flag = true;
    ros::Rate update_rate(30);
    while(ros::ok){
      if(inf_pub_flag == false){
        break;
      }
      takeOff();
      ros::spinOnce();
      update_rate.sleep();
    }
  }
  else if(button_toggle == "stopRecording"){
    stopRecording();
  }
  else if(button_toggle == "playback"){
    inf_pub_flag = true;
    playback(inf_pub_flag);
  }
  else if(button_toggle == "visualizerPlayback"){
    visualizerPlayback();
  }
}

void GUISUB::startRecording(){
  drone_sub = nh.subscribe("/current_state", 1000, &drone_sub_callback);
}

void GUISUB::writeToTextFiles(){
  /*Writes the collected drone position data to file and clears the vectors
  that hold that info.*/
  //writing gesture vector to output file
  std::ofstream outFile;
    outFile.open("/home/robot/DCC_Done/fancy_gest/ParticipantFiles/participant" + participantNumber + "/" + gestureFileName + ".txt");
  for (const auto &e : pts) outFile << e << "\n";
  //writing visualizer vector to output file
  std::ofstream outFile2;
  outFile2.open("/home/robot/DCC_Done/fancy_gest/ParticipantFiles/participant" + participantNumber + "/" + visualizerFileName + ".txt");
  for (const auto &t : viz_pts) outFile2 << t << "\n";
  //finished outputing

  //clearing vectors
  pts.clear();
  viz_pts.clear();
}

void GUISUB::land(){
  /*Lands the drone. Stops publishing after 8.5 seconds. At which time the
  drone should be at (0,0,0) [NED coords]*/
  ros::Rate update_rate(30);
  ros::Time start_time = ros::Time::now();
  ros::Duration elapsed_time;
  float print_et = 0.0;

  while(print_et < 8.5){
    //tell the drone to go to pos
    TrajRef land_state;
    land_state = landPrtcl(ros::Time::now() - start_time);
    traj_pub.publish(land_state);
    ros::spinOnce();
    update_rate.sleep();
    elapsed_time = ros::Time::now() - start_time;
    print_et = elapsed_time.toSec();
  }
}

TrajRef GUISUB::landPrtcl(const ros::Duration &cur_time){
  /*Time based trjectory. Takes in the current time, returns where the drone
  should be at that time.*/
  TrajRef land_state;
  float t = cur_time.toSec();
  float zpos, zvel;
  land_state.header.stamp = ros::Time::now();

  if(t < 4.0){ //set drone pos at origin
    land_state.pn = 0.0;
    land_state.pe = 0.0;
    land_state.pd = -1.0;
    land_state.vn = 0.0;
    land_state.ve = 0.0;
    land_state.vd = 0.0;
    land_state.yaw = 0.0;
  }
  else if(t < 8.05){ //decend
    float descent_t = t - 4.0;
    //dictate descent rate
    zpos = descent_t*1.0/4.0 - 1.0; //this is y = mx+b where y is zpos
    zvel = 1.0/4.0;
    //keep at orgin (x,y) decend (z)
    land_state.pn = 0.0;
    land_state.pe = 0.0;
    land_state.pd = zpos;
    land_state.vn = 0.0;
    land_state.ve = 0.0;
    land_state.vd = zvel;
    land_state.yaw = 0.0;
  }
  return land_state;
}

void GUISUB::takeOff(){
  TrajRef takeoff_state;
  takeoff_state.pn = 0.0;
  takeoff_state.pe = 0.0;
  takeoff_state.pd = -0.9;
  takeoff_state.vn = 0.0;
  takeoff_state.ve = 0.0;
  takeoff_state.vd = 0.0;
  takeoff_state.yaw = 0.0;
  takeoff_state.header.stamp = ros::Time::now();
  //tell the drone to go to pos
  traj_pub.publish(takeoff_state);
}

void GUISUB::stopRecording(){
  drone_sub.shutdown();
  int rp_size = pts.size();
  int viz_size = viz_pts.size();

  ROS_INFO("\n********************\nReplaySize: %d\nVisualizerSize: %d\n********************", rp_size, viz_size);
}

void GUISUB::playback(bool inf_pub_flag){
  /*Reads in a file and replays a prerecorded gesture via publishing the
  points to the drone.*/
  //iterate through vector and publish every 4 points on /reference_state topic
  inf_pos_hold_flag = true;
  ROS_INFO("Replaying:");
  ROS_INFO_STREAM(fileNamePlayback);
  ros::Rate update_rate(5);
  ros::Time start_time = ros::Time::now();
  ros::Duration gesture_elapsed_time;
  //open txt file and import to vector
  std::ifstream myfile("/home/robot/DCC_Done/fancy_gest/ParticipantFiles/participant" + participantNumber + "/" + fileNamePlayback + ".txt");

  temp_gest_pts.clear();

  for(std::string f; getline(myfile, f, '\n');) //pushing values in vector
    temp_gest_pts.push_back(std::stof(f));

  int counter = 1;
  int i = 0;
  float tempx;
  float tempy;
  float tempz;
  float tempyaw;
  float adjustedyaw;
  TrajRef playback_pts;

  while(i <= temp_gest_pts.size())
  {
    if(counter == 1)
    {
      tempx = temp_gest_pts[i];
      counter++;
      i++;
    }
    else if (counter == 2)
    {
      tempy = temp_gest_pts[i];
      counter++;
      i++;
    }
    else if (counter == 3)
    {
      tempz = temp_gest_pts[i];
      counter++;
      i++;
    }
    else if (counter == 4)
    {
      tempyaw = temp_gest_pts[i];
      adjustedyaw = tempyaw * 1;
      counter = 1;
      i++;

      //publish points
      playback_pts.pe = tempx;
      playback_pts.pn = tempy;
      playback_pts.pd = tempz;
      playback_pts.vn = 0.0;
      playback_pts.ve = 0.0;
      playback_pts.vd = 0.0;
      playback_pts.yaw = adjustedyaw;
      playback_pts.header.stamp = ros::Time::now();

      // std::cout << i << " x: " << tempx;
      // std::cout << " y: " << tempy;
      // std::cout << " z: " << tempz;
      // std::cout << " Y: " << tempyaw << std::endl;

      traj_pub.publish(playback_pts);
      ros::spinOnce(); //is this right?? I think so
      update_rate.sleep();
    }
  }
  //Hold last position
  gesture_elapsed_time = ros::Time::now() - start_time;
  float print_get = gesture_elapsed_time.toSec();
  ROS_INFO("Gesture Complete. Time Elapsed: %f", print_get);
  ROS_INFO("Holding Last Position");

  while(ros::ok){
    if(inf_pos_hold_flag == false){
      break;
    }
    playback_pts.header.stamp = ros::Time::now();
    traj_pub.publish(playback_pts);
    ros::spinOnce();
    update_rate.sleep();
  }
  myfile.close();
}

void GUISUB::visualizerPlayback(){
  /*Reads in a prerecorded gesture, creates an rviz marker and publishes that
  marker.*/
  ROS_INFO("VP Button Pressed!");
  //initialize rviz parameters
  markers.header.frame_id = "/robot";
  markers.header.stamp = ros::Time();
  markers.ns = "gesture_1";
  markers.id = 0;
  markers.type=visualization_msgs::Marker::POINTS;
  markers.action = visualization_msgs::Marker::ADD;
  markers.pose.orientation.x = 0.0;
  markers.pose.orientation.y = 0.0;
  markers.pose.orientation.z = 0.0;
  markers.pose.orientation.w = 1.0;
  markers.scale.x = .1; //size for marker
  markers.scale.y = .1; //size for marker
  markers.scale.z = .1; //size for marker
  markers.color.a = 1.0; //need alpha to 1!
  markers.color.r = 0.0;
  markers.color.g = 1.0;
  markers.color.b = 0.0;
  markers.lifetime = ros::Duration();
  vis_pub.publish(markers);

  //read in file
  std::ifstream myfile2;
  myfile2.open("/home/robot/DCC_Done/fancy_gest/ParticipantFiles/participant" + participantNumber + "/" + fileNameVisualizerPlayback + ".txt");
  temp_viz_pts.clear();

  for(std::string f; getline(myfile2, f, '\n');) //pushing values in vector
    temp_viz_pts.push_back(std::stof(f));

  //creating vector for visualizer
  int counter = 1;
  int i = 0;
  float tempx;
  float tempy;
  float tempz;
  while(i <= temp_viz_pts.size())
  {
    if(counter == 1)
    {
      tempx = temp_viz_pts[i];
      counter++;
      i++;
    }
    else if (counter == 2)
    {
      tempy = temp_viz_pts[i];
      counter++;
      i++;
    }
    else if (counter == 3)
    {
      tempz = temp_viz_pts[i];
      counter=1;
      i++;

      p.x = tempx;
      p.y = tempy;
      p.z = tempz;
      markers.points.push_back(p);
    }
  }
  vis_pub.publish(markers);
  //finish visualizing
  myfile2.close();
  ROS_INFO("Visualizing Gesture Complete");
}

void GUISUB::gesturePlayback(){
  ROS_INFO("GP Button Pressed!..what does this do?");
  // FileNameGesturePlayback = ui_.fileNameGesturePlayback->text();
  // fileNameGesturePlayback = FileNameGesturePlayback.toStdString();
  //
  // std::ifstream myfile3("/home/jake/Desktop/participant" + participantNumber + "/" + fileNameGesturePlayback + ".txt");
  //
  // temp_gest_pts.clear();
  //
  // for(std::string f; getline(myfile3, f, '\n');) //pushing values in vector
  //   temp_gest_pts.push_back(std::stof(f));
  //
  // int counter = 1;
  // int i = 0;
  // float tempx;
  // float tempy;
  // float tempz;
  // float tempyaw;
  // while(i <= temp_gest_pts.size())
  // {
  //   if(counter == 1)
  //   {
  //     tempx = temp_gest_pts[i];
  //     counter++;
  //     i++;
  //   }
  //   else if (counter == 2)
  //   {
  //     tempy = temp_gest_pts[i];
  //     counter++;
  //     i++;
  //   }
  //   else if (counter == 3)
  //   {
  //     tempz = temp_gest_pts[i];
  //     counter++;
  //     i++;
  //   }
  //   else if (counter == 4)
  //   {
  //     tempyaw = temp_gest_pts[i];
  //     counter = 1;
  //     i++;
  //
  //     //publish points
  //     //new
  //     TrajRef gesture_pts;
  //     gesture_pts.pn = tempx; std::cout << i << " x: " << tempx;
  //     gesture_pts.pe = tempy; std::cout << " y: " << tempy;
  //     gesture_pts.pd = tempz; std::cout << " z: " << tempz;
  //     gesture_pts.vn = 1.0; //TODO is this correct??
  //     gesture_pts.ve = 1.0; //TODO is this correct??
  //     gesture_pts.vd = 1.0; // TODO is this correct??
  //     gesture_pts.yaw = tempyaw; std::cout << " Y: " << tempyaw << std::endl;
  //     gesture_pts.header.stamp = ros::Time::now();
  //
  //     traj_pub.publish(gesture_pts);
  //     //ros::spinOnce(); //is this right?? I think so
  //     //ros::Time::sleepUntil(ros::Time::now() + ros::Duration(.00001));
  //   }
  // }
  // std::cout << "playing back gesture done." << std::endl;
  // myfile3.close();
}

GUISUB::~GUISUB(){
  //empty
}
