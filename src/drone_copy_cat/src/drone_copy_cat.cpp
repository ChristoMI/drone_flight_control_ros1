//
// drone_copy_cat.cpp
//
// Created: 15 Apr 2017
// Author: Rubi Quinones

//Updated and Overhauled 19 July 2019
//Author: Jake Chanenson

#include <drone_copy_cat.h>
#include "dcc_main/dcc_gui_info.h"

using namespace std;

ros::NodeHandle n;
ros::Publisher dcc_ui = n.advertise<dcc_main::dcc_gui_info>("/dcc/buttons", 1000);

//file variables
QString GestureFileName;
QString VisualizerFileName;
QString FileNamePlayback;
QString ParticipantNumber;
QString FileNameVisualizerPlayback;
QString FileNameGesturePlayback;
string gestureFileName;
string visualizerFileName;
string fileNamePlayback;
string participantNumber;
string fileNameVisualizerPlayback;
string fileNameGesturePlayback;
int gestureVSize; //size of vector gesture length


namespace drone_copy_cat
{
	DroneCopyCat::DroneCopyCat() : rqt_gui_cpp::Plugin(), widget_(0)
	{
		setObjectName("DroneCopyCat");
	}

	DroneCopyCat::~DroneCopyCat()
	{}

	void DroneCopyCat::initPlugin(qt_gui_cpp::PluginContext &context)
	{
		std::string full_name_space = getNodeHandle().getNamespace();
		std::vector<std::string> components;
		boost::split(components, full_name_space, boost::is_any_of("/"));
		components.pop_back();
		std::string name_space = boost::algorithm::join(components, "/");

		/* Setup the widget */
		widget_ = new QWidget();
		ui_.setupUi(widget_);
		context.addWidget(widget_);

		connect(ui_.visualize, SIGNAL(clicked()), this, SLOT(visualizerPlayback()));
		connect(ui_.startRecording, SIGNAL(clicked()), this, SLOT(startRecording()));
		connect(ui_.writeToTextFiles, SIGNAL(clicked()), this, SLOT(writeToTextFiles()));
		connect(ui_.stopRecording, SIGNAL(clicked()), this, SLOT(stopRecording()));
		connect(ui_.playback, SIGNAL(clicked()), this, SLOT(playback()));
		connect(ui_.land, SIGNAL(clicked()), this, SLOT(land()));
		connect(ui_.takeOff, SIGNAL(clicked()), this, SLOT(takeOff()));
	}

	void DroneCopyCat::shutdownPlugin()
	{}
		/*The functions below all are each respectively called when their button
		is pressed. They then send their relevant info over to gui_subscriber.cpp*/
		void DroneCopyCat::startRecording()
		{
			dcc_main::dcc_gui_info msg;
			std::stringstream ss;
			ss << "startRecording";
			msg.button = ss.str();
			dcc_ui.publish(msg);
			ui_.feedback->setText("Recording Started");
		}

		void DroneCopyCat::writeToTextFiles()
		{
			dcc_main::dcc_gui_info msg;
			std::stringstream ss;
			ss << "writeToTextFiles";
			msg.button = ss.str();
			GestureFileName = ui_.gestureFileName->text();
		  msg.GestureFileName = GestureFileName.toStdString();
			VisualizerFileName = ui_.visualizerFileName->text();
		  msg.VisualizerFileName = VisualizerFileName.toStdString();
		  ParticipantNumber = ui_.participantNumber->text();
		  msg.ParticipantNumber = ParticipantNumber.toStdString();
			dcc_ui.publish(msg);
			ui_.feedback->setText("Writing To File");
		}

		void DroneCopyCat::land()
		{
			dcc_main::dcc_gui_info msg;
			std::stringstream ss;
			ss << "land";
			msg.button = ss.str();
			dcc_ui.publish(msg);
			ui_.feedback->setText("Landing...");
		}

		void DroneCopyCat::takeOff()
		{
			dcc_main::dcc_gui_info msg;
			std::stringstream ss;
			ss << "takeOff";
			msg.button = ss.str();
			dcc_ui.publish(msg);
			ui_.feedback->setText("Taking Off...");
		}

		void DroneCopyCat::stopRecording()
		{
			dcc_main::dcc_gui_info msg;
			std::stringstream ss;
			ss << "stopRecording";
			msg.button = ss.str();
			dcc_ui.publish(msg);
			ui_.startRecording->setStyleSheet("color: rgb(0, 0, 0)");
			ui_.feedback->setText("Recording Stopped");
		}

		void DroneCopyCat::playback()
		{
			dcc_main::dcc_gui_info msg;
			std::stringstream ss;
			ss << "playback";
			msg.button = ss.str();
			FileNamePlayback = ui_.fileNamePlayback->text();
		  msg.FileNamePlayback = FileNamePlayback.toStdString();
			ParticipantNumber = ui_.participantNumber->text();
		  msg.ParticipantNumber = ParticipantNumber.toStdString();
			dcc_ui.publish(msg);
			ui_.feedback->setText("Playing Back...");
		}

		void DroneCopyCat::visualizerPlayback()
		{
			dcc_main::dcc_gui_info msg;
			std::stringstream ss;
			ss << "visualizerPlayback";
			msg.button = ss.str();
			FileNameVisualizerPlayback = ui_.fileNameVisualizerPlayback->text();
			msg.FileNameVisualizerPlayback = FileNameVisualizerPlayback.toStdString();
			ParticipantNumber = ui_.participantNumber->text();
		  msg.ParticipantNumber = ParticipantNumber.toStdString();
			dcc_ui.publish(msg);
			ui_.feedback->setText("Visualizing Gesture...");
		}
}

PLUGINLIB_EXPORT_CLASS(drone_copy_cat::DroneCopyCat, rqt_gui_cpp::Plugin) //needed for QT to work w/ ros
