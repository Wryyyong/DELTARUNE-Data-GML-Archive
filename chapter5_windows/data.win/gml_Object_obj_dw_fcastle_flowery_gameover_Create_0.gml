con = 0;
customcon = 0;
scene_counter = global.tempflag[94];
_flowery_float = true;
_flowery_hover = true;
_flowery_hover_siner = 0;
_flowery_y_target = 870;
fl_actor = -4;
global.interact = 1;
scr_setparty(1, 1);

for (var i = 0; i < 4; i++)
	global.hp[i] = global.maxhp[i];

blackall = scr_dark_marker(-10, -10, spr_pixel_white);
blackall.image_xscale = 999;
blackall.image_yscale = 999;
blackall.depth = 100;
blackall.image_blend = c_black;
blackall.image_alpha = 1;

if (scr_flag_get(1391) == 1 && scr_flag_get(1912) == 0) {
	_shine_marker = scr_dark_marker(740, 1070, spr_shine_white);

	with (_shine_marker) {
		scr_depth();
		image_speed = 0.1;
	}

	_shine_readable = instance_create(_shine_marker.x - 4, _shine_marker.y - 4, obj_readable_room1);

	with (_shine_readable)
		extflag = "hairclip";
}

show_convo = function(arg0, arg1 = 0) {
	times_talked = arg1;

	switch (arg0) {
		case "hairclip":
			con = 200;
			break;
	}
};
