kick = 0;
autodepth = 0;
fakey = 0;
fakevsp = -16;
grav = 1;
_angle = 0;
solidcheck = 0;
fakeinit = 120;
depth = 90000;
spd = 8;
direction = 188;

solidMeeting = function(arg0, arg1) {
	if (!solidcheck)
		return false;

	return place_meeting(arg0, arg1, obj_solidblock) || place_meeting(arg0, arg1, obj_solidenemy);
};
