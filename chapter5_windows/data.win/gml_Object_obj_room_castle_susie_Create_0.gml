con = -1;
customcon = -1;

if (scr_flag_get(393) == 1) {
	var susie_statue = instance_create(416, 224, obj_npc_sign);
	susie_statue.sprite_index = spr_dw_susie_statue;
	susie_statue.setdepth = 0;
	susie_statue.depth = 97000;
	susie_statue.extflag = "susieroom_statue";
}

_susie_plush = -4;
_susie_plush_readable = -4;
_susie_collision = -4;
_susie_plush_float = -4;
_ralsei_float = -4;

if (scr_flag_get(307) == 2) {
	if (scr_flag_get(1727) == 1) {
		var rand_pos_x = choose(20, 40, 60, 80);
		var rand_pos_y = choose(20, 30, 60, 80, 120, 160);
		var rand_angle = choose(-20, 20, 45, -45, 90, -90);
		_susie_plush_float = instance_create(rand_pos_x, rand_pos_y, obj_dw_castle_rooms_susie_doll);
		_susie_plush_float.image_angle = rand_angle;

		with (_susie_plush_float) {
			_throw = false;
			_thrown = true;
			scr_depth();
		}
	} else {
		_susie_plush = scr_dark_marker(200, 369, spr_dw_susie_plush);
		_susie_plush.sprite_index = spr_dw_susie_plush;

		with (_susie_plush)
			scr_depth();

		_susie_plush_readable = instance_create(_susie_plush.x - 8, _susie_plush.y - 8, obj_readable_room1);

		with (_susie_plush_readable)
			extflag = "susieroom_doll";

		_susie_collision = instance_create(_susie_plush.x - 16, _susie_plush.y - 16, obj_solidblockDark);

		with (_susie_collision)
			image_xscale = 0.8;
	}
}

var bed_readable = instance_create(151, 167, obj_readable_room1);

with (bed_readable) {
	extflag = "susieroom_bed";
	image_xscale = 4.25;
	image_yscale = 5.15;
}

var fridge_readable = instance_create(255, 167, obj_readable_room1);

with (fridge_readable) {
	extflag = "susieroom_fridge";
	image_xscale = 2;
	image_yscale = 2;
}

var wardrobe_readable = instance_create(359, 150, obj_readable_room1);

with (wardrobe_readable) {
	extflag = "susieroom_wardrobe";
	image_xscale = 6;
	image_yscale = 2.2;
}

_wardrobe_vfx = instance_create(361, 66, obj_dw_castle_rooms_susie_wardrobe);

with (_wardrobe_vfx)
	depth = 900000;

_times_talked = 0;

if (global.plot >= 390) {
	var credits_event = instance_create(0, 0, obj_credits_ch5_castle_rooms_susie);
	exit;
}

show_convo = function(arg0, arg1 = 0) {
	_times_talked = arg1;

	switch (arg0) {
		case "susieroom_bed":
			con = 10;
			break;

		case "susieroom_fridge":
			con = 20;
			break;

		case "susieroom_wardrobe":
			con = 30;

			if (scr_flag_get(1725) == 1)
				con = 35;

			break;

		case "susieroom_statue":
			con = 40;

			if (scr_flag_get(1726) >= 1)
				con = 45;

			break;

		case "susieroom_doll":
			con = 50;
			break;
	}
};
