cur_jewel = 0;
active = 0;

if (!variable_instance_exists(id, "skippable"))
	skippable = 1;

free = 0;
zurasu = 1;
zurasucon = 0;

if (!variable_instance_exists(id, "replace_round_with_floor"))
	replace_round_with_floor = false;

depth = 1600;
stay = 0;
xxx = camerax();
yyy = cameray();
mywriter = 432432;
side = 0;
paused = false;
_paused_invisible = false;
delay = -1;

if (!variable_instance_exists(id, "delays"))
	delays = [];

totalmsg = global.msgno;
msgno = 0;

calc_delay_time = function(arg0) {
	return floor((ease_out_quad(string_length(arg0) / 100, 0, 1, 1) * 80) + 45);
};

getdelay = function(arg0) {
	if (delays == -1)
		return -1;

	if (array_length(delays) > arg0) {
		if (delays[arg0] != -1)
			return delays[arg0];
	}

	if (string_pos("%", global.msg[arg0]) > 0) {
		if (arg0 == global.msgno)
			return 1;
		else
			return calc_delay_time(global.msg[arg0 + 1]);
	}

	return calc_delay_time(global.msg[arg0]);
};

if (!variable_instance_exists(id, "priority"))
	priority = 10;

if (!variable_instance_exists(id, "draw_bg"))
	draw_bg = true;

remfacex = 0;
remfacey = 0;
remwriterx = 0;
remwritery = 0;
runcheck = 0;
preventcskip = false;
myface = -4;

if (!variable_instance_exists(id, "small"))
	small = 0;

jpspecial = 0;

if (instance_exists(obj_mainchara)) {
	if (global.darkzone == 0) {
		if (obj_mainchara.y > (yyy + 130))
			side = 0;
	}

	if (global.darkzone == 1) {
		if (obj_mainchara.y > (yyy + 250))
			side = 0;
	}
}

f = 1;

if (global.darkzone == 1)
	f = 2;

nextside = 0;

with (obj_plat_player) {
	if (place_meeting(x, y, obj_plat_text_at_bottom_zone))
		other.nextside = 1;
}

drawdebug = 0;
drawdebugdialoguer = 0;
drawbox = true;
writer = -4;
boxheight = 1.5;
boxwidth = -1;
xoff = 0;
yoff = 0;
event_user(0);
