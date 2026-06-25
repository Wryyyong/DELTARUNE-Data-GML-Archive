event_inherited();
con = -2;
timer = 0;
touchsprite = spr_shinobeetle_hurt;
whichmonster = 0;
encounterno = 203;
encounterflag = 1481;

if (instance_exists(obj_dw_fcastle_shinobeetle_encounter))
	encounterflag = 1481;

fake_vspeed = 0;
fake_height = 0;
facing = 0;
init = 0;
hopcount = 0;
hopforever = 0;
hopmax = 1;
hopdelay = 4;
bbox = {
	x1: x,
	x2: x + 36,
	y1: y,
	y2: y + 26
};
drawx = 0;
drawscale = 1;
drawsiner = 0;
tempx = x;
superscalex = 0;
superdrawx = 0;
superscalexb = 1;
_hs = 0;
_vs = 0;
is_shi = trigger_extflag == "shijoke";

if (is_shi) {
	myencounter = 202;
	touchsprite = spr_scarecrow_hurt;
}

slow = false;

if (encounterflag > 0 && global.flag[encounterflag]) {
}

drawaura = true;
facing = 0;
drawsiner = 0;
auraalph = 1;
fakescale = 2;
btimer = 0;
battlemarker = -4;
special = false;
daddy = -4;
activearea = "none";
scarebubble = -4;

scarebubloc = function(arg0, arg1 = {
	x: x,
	y: y
}, arg2 = -1) {
	var me = id;
	var mouth = {
		x: me.x + 56,
		y: me.y + 56
	};
	var talklength = 40;
	var xloc = arg1.x;
	var yloc = arg1.y;
	var txloc = mouth.x + lengthdir_x(-talklength, 180 + point_direction(mouth.x, mouth.y, arg1.x, arg1.y));
	var tyloc = mouth.y + lengthdir_y(-talklength, 180 + point_direction(mouth.x, mouth.y, arg1.x, arg1.y));

	with (instance_create(xloc, yloc, obj_talkbubble)) {
		other.scarebubble = id;
		bubbletype = 0;
		tx = txloc;
		ty = tyloc;
		text = arg0;
		lifetime = arg2;
		dropColor = 2181609;
		follow = true;
		taillength = 60;
	}
};
