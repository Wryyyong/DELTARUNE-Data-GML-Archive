con = -1;
customcon = 0;
pitch = 1;

with (obj_caterpillarchara) {
	fun = 1;
	freeze = 1;
	visible = 0;
}

snd_stop_all();
global.currentsong[0] = snd_init("kikky_upgrade.ogg");
global.currentsong[1] = mus_loop_ext(global.currentsong[0], 1, 1);
scr_flag_set(1771, 4);
is_tigerbomb = (irandom(19) == 0) ? 1 : 0;
bomb_marker = scr_dark_marker(500, 310, (irandom(is_tigerbomb) == 0) ? spr_kikky_bomb : spr_tigerbomb);
bomb_interact = instance_create(500, 310, obj_readable_room1);
bomb_interact.image_xscale = 2;
bomb_interact.image_yscale = 2;

with (bomb_marker)
	scr_depth();

bomb_interact.extflag = "bomb";
bomb_collider = instance_create(520, 310, obj_solidblocksized);
bomb_marker.image_speed = 0.1;
debris_interact = instance_create(500, 310, obj_readable_room1);
debris_interact.x = 9999;
debris_interact.extflag = "debris";
coin_interact = instance_create(140, 280, obj_readable_room1);
coin_interact.image_xscale = 20;
coin_interact.extflag = "coin";

show_convo = function(arg0) {
	switch (arg0) {
		case "coin":
			con = 1;
			break;

		case "bomb":
			con = 2;
			break;

		case "debris":
			con = 99;
			break;
	}
};
