# How To Maintain
See the PDF "Drone Copy Cat Maintainer Document" at the top level of this workspace. 


/////////////////////////////////////////////////////////////////////////////////////

### Working on callback
* schanged name to drone_sub_callback
* fixed data type its subscribed to topic: /current_state looking for data type CurrentState
* CurrentState is a 13 entry vector. [pn, pe, d, vn, ve, vd, roll, pitch, yaw, rollrate, pitchrate,
					yawrate, deltat]
---------------------------------------------------------------------------------------------
### Working on landing()
* added orgin way point [x,y,z] [0,0,-1]
* added desecnt loop that should take 4 seconds for the drone to descend 1 meter

----------------------------------------------------------------------------------------------
### Working on takeoff()
* added origin way point [x,y,z] [0,0,-1]
----------------------------------------------------------------------------------------------
### Trouble shooting QT ui
* perhaps QCoreApplication::processEvents() is what I am looking for? Yes, but we've rewrote everything so this isn't even an issue any more


Finished!

