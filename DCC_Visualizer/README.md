# DCC_Viz
This program graphs (x,y,z) points in a 3D line graph.

## Input
The program reads in points from a .txt file in the format of _x-cord\n y-cord\n z-cord_ then repeat for each coord

## Fisrt Time Setup
1. Open the viz.py file and look for the varaible `filename`
2. Modify this string to naviage to the folder your files are stored in
3. _(Optional)_ comment out `pNum` to skip the participant section if all of your viz files are in
	the same folder.
4. In a unix shell navigate to the folder where viz.py is stored.
  4a. Type in `$chmod +x viz.py` to give the file exacutable permissions. 

## How To Run
1. In a unix shell navigate to the folder DCC_Visualizer.
2. Type `$./viz.py`
3. Follow the on screen prompts.
4. **NOTE: The autoscale feature for the gesture viz may be too zoomed in or too zoomed out.
	This would cause your path to look strange at best or unrecognizable at worst. If
	this happens, set your own axis scale manually (options 1 or 2) until it looks 
	correct.**


