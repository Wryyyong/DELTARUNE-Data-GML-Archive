scr_darksize();
timer = 0;
siner = 0;
con = 0;
image_speed = 0.25;
scr_depth();
drawaura = true;
auraalph = 1;
fakescale = 2;
alertradius = 60;
emarker = -4;
encounterflag = 0;
encounterno = 212;
dir = choose(0, 1);
leftbound = xstart - 120;
rightbound = xstart + 120;
hsp = 0;
vsp = 0;
scr_depth_alt();
position_index = -1;

if (instance_exists(obj_dw_cliff_kawkawdash)) {
	encounterflag = 1476;
	encounterno = 204;
}

if (global.flag[encounterflag] == 1)
	instance_destroy();
