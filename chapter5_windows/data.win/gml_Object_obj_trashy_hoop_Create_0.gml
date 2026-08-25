image_speed = 0;
mask_index = mask_empty;
visible = false;
bottom = instance_create_depth(x, y, 4.9, obj_marker);

with (bottom) {
	sprite_index = spr_trashy_hoop;
	image_index = 1;
	image_speed = 0;
	visible = false;
}

active = false;
goal = 1;
writer = 0;

do_mercy = function(arg0 = 3) {
	if (!i_ex(writer)) {
		writer = scr_mercyadd(obj_trashy_trio.myself, arg0);

		with (writer) {
			x += 20;
			y -= 50;
			ystart = y;
			noextend = true;
			killtimer = -9999;
			delaytimer = -9999;
			delay = -9998;
		}
	} else {
		with (writer) {
			damage += arg0;
			damagemessage = "+" + string(damage) + "%";
			var _pitch = 1.4;
			snd_play_x(snd_mercyadd, 0.8, _pitch);
			global.mercymod[obj_trashy_trio.myself] = scr_approach(global.mercymod[obj_trashy_trio.myself], 100, arg0);
		}
	}

	if (global.mercymod[obj_trashy_trio.myself] >= 100) {
		with (obj_trashy_trio)
			do_postturn = true;

		with (obj_battlecontroller)
			noreturn = true;
	}
};

box1 = [x - (20 * image_xscale), y - 8, x - (60 * image_xscale), y + 8];
box2 = [x - (60 * image_xscale), y - 5, x - (70 * image_xscale), y + 5];
box3 = [x - (20 * image_xscale), y - 5, x - (10 * image_xscale), y + 5];
