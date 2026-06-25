con = -1;
customcon = -1;
npc_animate = false;
npc_animate_target = -4;
_elnina_npc = scr_dark_marker(315, 138, spr_npc_elnina_talk);

with (_elnina_npc)
	scr_depth();

_elnina_collision = instance_create(_elnina_npc.x + 20, _elnina_npc.y + 40, obj_solidblockDark);

with (_elnina_collision) {
	image_yscale = 2;
	image_xscale = 1.6;
}

_starwalker_marker = -4;
var have_starwalker = scr_flag_get(254) > 0;

if (have_starwalker) {
	_starwalker_marker = scr_marker(300, 227, spr_npc_originalstarwalker_walk_down);

	with (_starwalker_marker) {
		scr_depth();
		image_speed = 0.2;
	}
}

_weather_readable = instance_create(260, 220, obj_readable_room1);

with (_weather_readable) {
	extflag = "dojo_weather";
	image_xscale = 6;
	image_yscale = 2;
}

if (have_starwalker)
	_weather_readable.extflag = "dojo_weather_starwalker";

_lanino_npc = scr_dark_marker(0, 0, spr_npc_lanino_talk);

with (_lanino_npc) {
	scr_flip("x");
	x = 312;
	y = 140;
	scr_depth();
}

_lanino_collision = instance_create(242, 178, obj_solidblockDark);

with (_lanino_collision) {
	image_yscale = 2;
	image_xscale = 1.6;
}

var _pants_wolf = instance_create(484, 56, obj_npc_room);

with (_pants_wolf) {
	extflag = "dojo_wolf";
	sprite_index = spr_blockguy_pants_only;
	scr_depth();
}

var _pants_training = instance_create(430, 150, obj_npc_room);

with (_pants_training) {
	extflag = "dojo_training";
	sprite_index = spr_blockguy_pants_single;
	scr_flip("x");
	scr_depth();
}

if (!scr_recruited_all_previous()) {
	var _nubert = instance_create(123, 170, obj_npc_room);

	with (_nubert) {
		sprite_index = spr_npc_nubert;
		extflag = "dojo_nubert";
		scr_depth();
	}
}

var desk_marker = scr_marker(84, 112, bg_dw_dojo_help_desk);

with (desk_marker)
	scr_depth();

var desk_collider = instance_create(84, 115, obj_soliddark);
desk_collider.image_xscale = 4;
desk_collider.image_yscale = 1.5;
var help_marker = scr_marker(115, 30, bg_dw_dojo_help);
help_marker.sprite_index = spr_castle_dojo_sign_love;
help_marker.image_xscale = 2;
help_marker.image_yscale = 2;

with (help_marker)
	scr_depth();

var clover_npc = instance_create(370, 248, obj_npc_room);
clover_npc.sprite_index = spr_clubs_idle;

with (clover_npc)
	scr_depth();

var capn_npc = instance_create(460, 230, obj_npc_room_animated);
capn_npc.sprite_index = spr_hatguy_idle;

with (capn_npc)
	scr_depth();

_times_talked = 0;

show_convo = function(arg0, arg1 = 0) {
	_times_talked = arg1;

	switch (arg0) {
		case "dojo_weather":
			if (scr_flag_get(1469) == 0) {
				scr_flag_set(1469, 1);
				con = 0;
			} else {
				con = 10;
			}

			break;

		case "dojo_capn":
			if (scr_flag_get(1720) == 0)
				con = 20;
			else
				con = 30;

			break;

		case "dojo_weather_starwalker":
			if (scr_flag_get(1882) == 0) {
				scr_flag_set(1882, 1);
				con = 40;
			} else {
				con = 45;
			}

			break;
	}
};
