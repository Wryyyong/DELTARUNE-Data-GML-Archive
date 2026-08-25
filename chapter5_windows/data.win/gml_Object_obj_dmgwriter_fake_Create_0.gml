mercytimer = 0;
spec = 0;
delaytimer = 0;
delay = 2;
active = 0;
damage = 999;
bounces = 0;
type = -1;
stretch = 0.2;
stretchgo = 1;
lightf = merge_color(c_purple, c_white, 0.6);
lightb = merge_color(c_aqua, c_white, 0.5);
lightg = merge_color(c_lime, c_white, 0.5);
lighty = merge_color(c_yellow, c_white, 0.3);
aqcolor = merge_color(c_aqua, c_blue, 0.3);
init = 0;
kill = 0;
killtimer = 0;
killactive = 0;
killamount = 1;

with (obj_dmgwriter) {
	if (type != 3)
		killtimer = 0;
}

snapback = true;
reverse = false;
specialmessage = 0;
stayincamera = 1;
xx = camerax();
message_sprite = scr_84_get_sprite("spr_battlemsg");
depth = -8500;
sever = false;
severed = 0;
disappear = false;
regrow_frame = 0;
regrow_offsets = [0, 0, 0];
regrowing = false;
