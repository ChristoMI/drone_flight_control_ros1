// drone_copy_cat.h
// Created: 15 Apr 2017
// Author: Rubi Quinones

//Updated 19 July 2019
//Author Jake Chanenson

#ifndef __DRONE_COPY_CAT_H__
#define __DRONE_COPY_CAT_H__

//ros
#include <ros/ros.h>
#include <ros/console.h>
#include "rosbag/bag.h"
#include <rosbag/view.h>
#include <std_msgs/String.h>
#include <ros/node_handle.h>

//ui
#include <rqt_gui_cpp/plugin.h>
#include <ui_drone_copy_cat.h>
#include <pluginlib/class_list_macros.h>
#include <QMessageBox>
#include <QProcess>
#include <QChar>
#include <QDebug>
#include <QWidget>
#include <QPainter>
#include <QStringList>
// #include <QCoreApplication> if laggy ui trun on

//misc
#include <string>
#include <float.h>
#include <boost/algorithm/string.hpp>
#include <boost/algorithm/string/join.hpp>
#include <boost/foreach.hpp>


using namespace std;

namespace drone_copy_cat
{

class DroneCopyCat : public rqt_gui_cpp::Plugin
	{
	Q_OBJECT
	public:
		DroneCopyCat();
		virtual ~DroneCopyCat();
		virtual void initPlugin(qt_gui_cpp::PluginContext &context);
		virtual void shutdownPlugin();

	Q_SIGNALS:

	private Q_SLOTS:
		void writeToTextFiles();
		void stopRecording();
		void playback();
		void land();
		void startRecording();
		void visualizerPlayback();
		void takeOff();
		void gesturePlayback();

	private:
		Ui::DroneCopyCatWidget ui_;
		QWidget *widget_;

		// ROS Stuff
		// Add any other ROS related items here if needed

	};
}

#endif /* __DRONE_COPY_CAT_H__ */
