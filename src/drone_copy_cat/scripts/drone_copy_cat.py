#!/usr/bin/env python
#NOTE: Ensure this file is exacutable (chmod +x yourfile.py) if there is a laucn error ~JC
import sys

from rqt_gui.main import Main

main = Main()
sys.exit(main.main(sys.argv, standalone='drone_copy_cat'))
