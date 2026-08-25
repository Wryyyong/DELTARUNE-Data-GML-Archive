if (!platinit) {
	y_plat = y;
	yscale_plat = 0.5;

	if (floating)
		yscale_plat = 2;

	scr_plat_depthcast();
	y_ow = y;
	yscale_ow = 2;
	ignore_yorigin = 0;
	wings = -4;
	floortex = instance_place(x, y, obj_plat_floortex);

	if (instance_exists(floortex)) {
		y_ow = y;
		y_plat = floortex.y - 3;
	}

	platinit = true;

	with (instance_create(x - 10, y_ow - 20, obj_solidblock)) {
		other.blocks[0] = id;
		image_xscale = 1;
		image_yscale = 1;
	}
}

if (myinteract == 3) {
	if (i_ex(mydialoguer) == false) {
		global.interact = 0;
		myinteract = 0;

		with (obj_mainchara)
			onebuffer = 5;
	}
}

var lastmode = mode;
mode = obj_platswap.mode;
var _incr = 0.2;
var maxnum = image_number - 1;
pal_index = scr_wrap(pal_index + _incr, 0, 6);

if (mode == 0) {
	scr_depth_alt(self);
	maxnum = 0;
} else if (mode != lastmode) {
	scr_plat_depthcast();
}

if (mode == 1 && i_ex(obj_dw_garden_aquahole) && obj_dw_garden_aquahole.firsttime)
	can_hit = false;

image_index = scr_clamp_gradual(image_index, maxnum, maxnum, 0.25);

if (i_ex(wings)) {
	wings.x = x;
	wings.y = y + 60;
	wings.depth = depth + 1;
}

shinetimer++;
var sgn = 1;

if (!visible)
	sgn = -1;

for (var i = 0; i < 1; i++)
	blocks[i].x = abs(blocks[i].x) * sgn;

if (global.flag[24] == 0 || (i_ex(obj_mainchara) && obj_mainchara.holding_item != -4))
	pal_index = 7;

if (mode == 0) {
	with (obj_plat_windcontroller_new) {
		if (winddirection == 90) {
			with (other)
				event_user(1);
		}
	}
}

if (timer > 0) {
	timer--;

	if (timer == 0) {
		with (object_index) {
			hit = 0;
			can_hit = 1;
		}

		audio_stop_sound(snd_impact);
		snd_play_pitch(snd_impact, 1.25);
	}
} else {
}
