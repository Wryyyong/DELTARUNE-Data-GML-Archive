text = "text";
lifetime = -1;
timer = 0;
init = 0;
tx = -999;
ty = -999;
clear = true;
depth = 5000;

step_func = function() {
};

var __count = instance_number(object_index);

if (__count != 1)
	depth -= (__count * 2);

tailwidth = 8;
taillength = -1;
bubblewidth = -1;
bubbleheight = -1;
bubblepadding = 0;
outlineThickness = 2;
outlineColor = 0;
textbubbleColor = 16777215;
textColor = 0;
dropColor = 65535;
dropshadow = true;
speaker = "";
stayonscreen = 0;
talk = false;
talkdelay = 1;
talkrate = 2;
talksnd = 284;
talkcount = 4;
pitchmod = 0.1;
bubbletype = 0;
type1direction = 0;
t2x = 0;
t2y = 0;
tailxoffset = 0;
tailyoffset = 0;
parallax_depth = 0;
specialtalk = "none";
