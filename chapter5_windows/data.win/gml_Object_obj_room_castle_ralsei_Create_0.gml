con = -1;
_times_talked = 0;
var ralsei_window = scr_dark_marker(255, 48, bg_dw_ralsei_room_window);
ralsei_window.depth = 990000;
ralsei_window.image_speed = 0.07;
_closet = -4;
_cushion = -4;
_trash = -4;

set_ralsei_room = function() {
	var bed = scr_dark_marker(420, 136, spr_dw_castle_ralsei_bed);

	with (bed)
		depth = 16777116;

	var bed_readable = instance_create(bed.x + 20, bed.y + 50, obj_readable_room1);

	with (bed_readable) {
		extflag = "ralseiroom_bed";
		image_xscale = 2;
		image_yscale = 4;
	}

	var fridge = scr_dark_marker(120, 114, spr_dw_castle_ralsei_fridge);

	with (fridge)
		scr_depth();

	var fridge_readable = instance_create(fridge.x + 10, fridge.y + 10, obj_readable_room1);

	with (fridge_readable) {
		extflag = "ralseiroom_fridge";
		image_xscale = 2;
		image_yscale = 4;
	}

	var books = scr_dark_marker(120, 320, spr_dw_castle_ralsei_books);

	with (books)
		scr_depth();

	var books_readable = instance_create(books.x + 10, books.y + 10, obj_readable_room1);

	with (books_readable)
		extflag = "ralseiroom_books";

	var rug = scr_dark_marker(236, 240, spr_dw_castle_ralsei_rug);

	with (rug)
		depth = 16777116;

	_closet = scr_dark_marker(198, 118, spr_dw_closet);

	with (_closet)
		scr_depth();

	var closet_readable = instance_create(_closet.x + 10, _closet.y + 20, obj_readable_room1);

	with (closet_readable) {
		extflag = "ralseiroom_closet";
		image_xscale = 2;
		image_yscale = 4;
	}

	var haystack = scr_dark_marker(200, 91, spr_dw_teevie_haystack);
	haystack.depth = _closet.depth - 10;
	var tea_saucer = scr_dark_marker(170, 380, spr_tea_party_plate);

	with (tea_saucer)
		scr_depth();

	var tea_cup = scr_dark_marker(tea_saucer.x + 3, tea_saucer.y - 4, spr_tea_party_cup);
	tea_cup.depth = tea_saucer.depth - 10;
	var tea_pot = scr_dark_marker(200, 375, spr_tea_party_pot);

	with (tea_pot)
		scr_depth();

	var tea_readable = instance_create(tea_cup.x, tea_cup.y, obj_readable_room1);

	with (tea_readable) {
		extflag = "ralseiroom_tea";
		image_xscale = 2;
	}

	var tea_collision = instance_create(tea_cup.x, tea_cup.y, obj_solidblockDark);

	with (tea_collision)
		image_yscale = 0.5;

	if (scr_flag_get(864) == 1) {
		var ladder_left = scr_dark_marker(300, 130, spr_dw_castle_ralsei_ladder);

		with (ladder_left)
			scr_depth();

		var ladder_left_collision = instance_create(ladder_left.x, ladder_left.y + 40, obj_solidblockDark);
		var ladder_right = scr_dark_marker(380, 130, spr_dw_castle_ralsei_ladder);

		with (ladder_right)
			scr_depth();

		var ladder_right_collision = instance_create(ladder_right.x, ladder_right.y + 40, obj_solidblockDark);
	} else {
		layer_destroy("CLIMBING");
	}

	if (scr_flag_get(865) == 1)
		_cushion = instance_create(469, 350, obj_dw_castle_rooms_ralsei_cushion);

	if (scr_flag_get(307) == 1) {
		var ralsei_plush = instance_create(183, 282, obj_npc_sign);
		ralsei_plush.sprite_index = spr_dw_ralsei_plush;
		ralsei_plush.extflag = "ralseiroom_doll";

		with (ralsei_plush)
			scr_depth();
	}
};

set_trash = function() {
	var trash_sprite = (scr_flag_get(394) == 1) ? 8517 : 4007;
	_trash = scr_dark_marker(120, 250, trash_sprite);

	with (_trash) {
		scr_depth();

		if (scr_flag_get(394) == 1) {
			y -= 10;
			depth = 96900;
		}
	}
};

smallen_trash = function() {
	_trash.sprite_index = (scr_flag_get(394) == 1) ? spr_dw_icee_cushion_smaller : bg_dw_castle_trash_smaller;
	var trash_collision = instance_create(_trash.x + 4, _trash.y + 8, obj_solidblockDark);

	with (trash_collision) {
		image_yscale = 0.8;
		image_xscale = 0.8;
	}

	if (scr_flag_get(394) == 1) {
		with (trash_collision) {
			x = 126;
			y = 260;
			image_xscale = 1.2;
		}
	}

	var trash_readable = instance_create(_trash.x + 10, _trash.y + 10, obj_readable_room1);

	with (trash_readable) {
		extflag = "ralseiroom_trash";

		if (scr_flag_get(394) == 1) {
			image_xscale = 2;
			image_yscale = 2;
		}
	}
};

room_messup = function() {
	_window_small = scr_dark_marker(134, 12, spr_dw_castle_ralsei_window);

	with (_window_small) {
		image_speed = 0.07;
		scr_depth();
	}

	_trashy = scr_dark_marker(398, 216, spr_npc_trashy);

	with (_trashy) {
		image_speed = 0.2;
		scr_depth();
	}

	_lancer_tuba = scr_dark_marker(340, 230, spr_npc_lancer_tuba);

	with (_lancer_tuba) {
		image_speed = 0.2;
		scr_depth();
	}

	_boombox = scr_dark_marker(340, 190, spr_cc_boombox);

	with (_boombox) {
		image_speed = 0.2;
		scr_depth();
	}

	_painting_lancer = scr_dark_marker(379, 85, spr_cc_lancerpainting);

	with (_painting_lancer)
		depth = 989900;

	_fire = [];
	_fire[0] = scr_dark_marker(482, 320, spr_castle_town_cafe_fire);

	with (_fire[0]) {
		image_speed = 0.2;
		scr_depth();
	}

	_fire[1] = scr_dark_marker(410, 350, spr_castle_town_cafe_fire);

	with (_fire[1]) {
		image_speed = 0.2;
		scr_depth();
	}

	_fire[2] = scr_dark_marker(128, 366, spr_castle_town_cafe_fire);

	with (_fire[2]) {
		image_speed = 0.2;
		scr_depth();
	}

	_fire[3] = scr_dark_marker(355, 254, spr_castle_town_cafe_fire);

	with (_fire[3]) {
		image_speed = 0.2;
		scr_depth();
	}

	_disco = instance_create(0, 0, obj_dojofx);

	with (_disco)
		scr_depth();

	_rouxls = scr_dark_marker(150, 158, spr_npc_rouxls_lamp);

	with (_rouxls) {
		image_speed = 0.1;
		scr_depth();
	}

	_queen = scr_dark_marker(425, 14, spr_queenart_mona);

	with (_queen) {
		image_speed = 0.2;
		depth = 16777116;
	}

	_bed = scr_marker(245, 204, spr_dw_castle_lancer_bed);

	with (_bed)
		scr_depth();
};

room_cleanup = function() {
	with (_window_small)
		instance_destroy();

	with (_trashy)
		instance_destroy();

	with (_boombox)
		instance_destroy();

	with (_painting_lancer)
		instance_destroy();

	with (_lancer_tuba)
		instance_destroy();

	var i = array_length(_fire) - 1;

	while (i >= 0) {
		with (_fire[i])
			instance_destroy();

		i--;
	}

	with (obj_dojofx_front)
		instance_destroy();

	with (_disco) {
		with (ball)
			instance_destroy();

		with (ballback)
			instance_destroy();

		instance_destroy();
	}

	with (_rouxls)
		instance_destroy();

	with (_queen)
		instance_destroy();

	with (_bed)
		instance_destroy();

	smallen_trash();
};

show_convo = function(arg0, arg1 = 0) {
	_times_talked = arg1;

	switch (arg0) {
		case "ralseiroom_bed":
			con = 20;
			break;

		case "ralseiroom_fridge":
			con = 30;
			break;

		case "ralseiroom_books":
			con = 40;
			break;

		case "ralseiroom_trash":
			con = 50;
			break;

		case "ralseiroom_closet":
			con = 60;

			if (scr_flag_get(1728) == 1)
				con = 65;

			break;

		case "ralseiroom_doll":
			con = 70;
			break;

		case "ralseiroom_tea":
			con = 80;

			if (scr_flag_get(1729) >= 1)
				con = 85;

			break;

		case "ralseiroom_cushion":
			con = 110;

			if (scr_flag_get(1730) >= 1)
				con = 115;

			break;
	}
};

if (scr_flag_get(710) == 2 && scr_flag_get(1458) == 0) {
	if (scr_flag_get(1459) == 0) {
		con = 0;
		snd_free_all();
		set_ralsei_room();
		room_messup();
		set_trash();
		blackall = scr_dark_marker(-10, -10, spr_pixel_white);
		blackall.image_xscale = 999;
		blackall.image_yscale = 999;
		blackall.depth = -110;
		blackall.image_blend = c_black;
	} else {
		set_ralsei_room();
		set_trash();
		smallen_trash();
		exit;
	}
} else {
	layer_destroy("PROP_COLLISION");
	layer_destroy("CLIMBING");

	if (global.flag[307] == 1) {
		var ralsei_plush = instance_create(140, 345, obj_npc_sign);
		ralsei_plush.sprite_index = spr_dw_ralsei_plush;

		with (ralsei_plush) {
			extflag = "ralseiroom_doll";
			scr_depth();
		}
	}

	var room_scene = instance_create(0, 0, obj_ch4_PDC06B);
}
