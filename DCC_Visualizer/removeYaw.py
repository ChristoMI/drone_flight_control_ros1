#!/usr/bin/env python

f = open("casey_test.txt", "r")
nf = open("casey_test_viz.txt", "w")
count = 0

while True:
	line = f.readline()
	if not line:
		break
	if count != 3:
		nf.write(line)
		count = count + 1
	else:
		count = 0

