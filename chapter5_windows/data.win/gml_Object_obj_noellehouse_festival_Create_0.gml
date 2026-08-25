con = -1;
customcon = 0;
npc_animate = false;
npc_animate_target = -4;
trigger = -4;

if (scr_flag_get(1402) == 0) {
	con = 0;
	trigger = instance_create(400, 330, obj_trigger);

	with (trigger)
		image_yscale = 10;
}

kris_marker = -4;
npc_group_left = [];
npc_group_right = [];
event_started = false;
murmur_sound = -4;
snd_stop(snd_crowd_murmur);
catti_track[0] = -4;
catti_track[1] = -4;
bratty_track[0] = -4;
bratty_track[1] = -4;
burger_shake = true;
burger_timer = 0;
burger_note = false;
burger_note_timer = 0;
burgerpants_marker = instance_create(280, 242, obj_noellehouse_festival_pizzapants);

with (burgerpants_marker) {
	depth = 96802;

	if (scr_flag_get(1402) > 0)
		instance_destroy();
}

if (scr_flag_get(1402) > 0)
	burger_shake = false;

burger_box = scr_marker(280, 278, spr_burgerpants_box);
burger_box.depth = 96800;
stage_cover_marker = scr_marker(247, 176, spr_festival_stage_closing);

with (stage_cover_marker) {
	depth = 96790;

	if (scr_flag_get(1402) > 0)
		image_index = 16;
}

bratty_marker = instance_create(260, 345, obj_npc_facing);

with (bratty_marker) {
	extflag = "pizza_bratty";
	dtsprite = spr_bratty_disappointed;
	ltsprite = spr_bratty_disappointed;
	utsprite = spr_bratty_back;
	rtsprite = spr_bratty_disappointed;
	facing = 2;
	dfacing = 2;

	if (scr_flag_get(1402) > 0) {
		facing = 0;
		dfacing = 0;
		x = 494;
		y = 334;

		if (scr_flag_get(1403) == 3) {
			dtsprite = spr_bratty_mad;
			ltsprite = spr_bratty_mad;
			rtsprite = spr_bratty_mad;
		}
	}

	if (scr_flag_get(1403) == 1)
		instance_destroy();

	scr_depth();
}

nicecream_marker = instance_create(308, 340, obj_npc_room);

with (nicecream_marker) {
	extflag = "pizza_nicecream";
	sprite_index = spr_nicecream_down_face_up;

	if (scr_flag_get(1402) > 0) {
		sprite_index = spr_npc_nicecream;
		x = 536;
		y = 328;
	}

	if (scr_flag_get(1403) == 2) {
		sprite_index = spr_nicecream_down_face_up;
		x = 355;
		y = 343;
	}

	scr_depth();
}

catty_marker = instance_create(335, 353, obj_npc_facing);

with (catty_marker) {
	extflag = "pizza_catty";
	dtsprite = spr_catty_omg;
	ltsprite = spr_catty_omg;
	utsprite = spr_catty_back;
	rtsprite = spr_catty_omg;
	facing = 2;
	dfacing = 2;

	if (scr_flag_get(1402) > 0) {
		facing = 0;
		dfacing = 0;
		x = 528;
		y = 342;
	}

	if (scr_flag_get(1403) == 3)
		instance_destroy();

	scr_depth();
}

milk_marker = instance_create(562, 316, obj_npc_room);

with (milk_marker) {
	sprite_index = spr_npc_milklooker;
	extflag = "pizza_milk";
	scr_depth();
}

milk_block = -4;
snail_marker = instance_create(376, 344, obj_npc_room);

with (snail_marker) {
	sprite_index = spr_npc_snailcar;
	extflag = "pizza_snail";
	scr_depth();
}

snail_collider = instance_create(snail_marker.x, snail_marker.y, obj_solidblockLight);

with (snail_collider)
	image_xscale = 3;

talk_prompt = [];
npc_crowd = [];
crowd_bounce = false;
crown_bounce_timer = 0;
crowd_bounce_stop = false;
crowd_collider = instance_create(243, 327, obj_solidblockLight);

with (crowd_collider)
	image_xscale = 7.8;

if (scr_flag_get(1402) > 0) {
	with (crowd_collider)
		instance_destroy();
}

set_npcs = function(arg0) {
	npc_crowd = arg0;

	for (var i = 0; i < array_length(npc_crowd); i++)
		npc_crowd[i].image_blend = merge_color(c_navy, c_red, 0.2);
};

part_crowd = function() {
	for (var i = 0; i < array_length(npc_crowd); i++) {
		var marker = npc_crowd[i];
		var target_x_offset = -8;
		var move_speed = 4;

		if (marker.x < 305) {
			if (marker.x >= 290) {
				target_x_offset = -12;
				move_speed = 8;
			}

			if (marker.x >= 300) {
				target_x_offset = -16;
				move_speed = 10;
			}
		} else {
			target_x_offset = 18;
			move_speed = 10;

			if (marker.x >= 350) {
				target_x_offset = 16;
				move_speed = 8;
			}

			if (marker.x >= 370) {
				target_x_offset = 10;
				move_speed = 4;
			}
		}

		scr_lerpvar_instance(marker, "x", marker.xstart, marker.xstart + target_x_offset, move_speed);
	}
};

close_crowd = function() {
	for (var i = 0; i < array_length(npc_crowd); i++) {
		var marker = npc_crowd[i];
		scr_lerpvar_instance(marker, "y", marker.y, marker.ystart + 200, 60 + choose(-8, 0, 8));
		scr_doom(marker, 70);
	}

	with (crowd_collider)
		instance_destroy();
};

show_convo = function(arg0) {
	npc_animate = false;
	npc_animate_target = -4;

	switch (arg0) {
		case "pizza_bratty":
			con = 10;
			npc_animate = true;
			npc_animate_target = bratty_marker;

			if (scr_flag_get(1403) == 2)
				con = 70;
			else if (scr_flag_get(1403) == 3)
				con = 76;

			break;

		case "pizza_nicecream":
			con = 20;

			if (scr_flag_get(1403) == 1)
				con = 60;
			else if (scr_flag_get(1403) == 2)
				con = 74;
			else if (scr_flag_get(1403) == 3)
				con = 62;

			break;

		case "pizza_catty":
			con = 30;
			npc_animate = true;
			npc_animate_target = catty_marker;

			if (scr_flag_get(1403) == 1)
				con = 80;
			else if (scr_flag_get(1403) == 2)
				con = 82;

			break;

		case "pizza_milk":
			con = 40;
			npc_animate = true;
			npc_animate_target = milk_marker;

			if (event_started) {
				con = 110;

				if (scr_flag_get(1453) > 0)
					con = 120;
			}

			if (scr_flag_get(1403) == 1)
				con = 42;
			else if (scr_flag_get(1403) == 2)
				con = 46;
			else if (scr_flag_get(1403) == 3)
				con = 44;

			break;

		case "pizza_snail":
			con = 48;
			npc_animate = true;
			npc_animate_target = snail_marker;
			break;
	}
};

show_talk_prompt = function(arg0, arg1 = 0, arg2 = 0) {
	var index = array_length(talk_prompt);
	var x_offset = sprite_get_width(arg0.sprite_index) / 2;
	var y_offset = -12;
	var balloon_sprite = scr_marker(arg0.x + x_offset + arg1, arg0.y + y_offset + arg2, spr_emote_ellipsis);
	balloon_sprite.image_alpha = 0;
	balloon_sprite.depth = 60000;
	scr_script_delayed(scr_lerpvar_instance, (index * 8) + 1, balloon_sprite, "y", balloon_sprite.ystart + 10, balloon_sprite.ystart, 21, -2, "out");
	scr_script_delayed(scr_lerpvar_instance, (index * 8) + 1, balloon_sprite, "image_alpha", 0, 1, 8);
	scr_script_delayed(scr_lerpvar_instance, (index * 12) + 1, balloon_sprite, "image_index", 0, 2, 8);
	talk_prompt[index][0] = arg0;
	talk_prompt[index][1] = balloon_sprite;
};

remove_talk_prompts = function() {
	for (var i = 0; i < array_length(talk_prompt); i++) {
		var balloon_sprite = talk_prompt[i][1];
		scr_lerpvar_instance(balloon_sprite, "y", balloon_sprite.ystart, balloon_sprite.ystart + 10, 16);
		scr_lerpvar_instance(balloon_sprite, "image_alpha", 1, 0, 8);
		scr_doom(balloon_sprite, 20);
	}

	talk_prompt = [];
};

regain_control = function() {
	global.interact = 0;
	global.facing = 0;
	var kr_x = kr_actor.x;
	var kr_y = kr_actor.y;
	obj_mainchara.x = kr_x;
	obj_mainchara.y = kr_y;
	obj_mainchara.visible = 1;
	obj_mainchara.cutscene = 0;
	var su_x = su_actor.x;
	var su_y = su_actor.y;
	var no_x = no_actor.x;
	var no_y = no_actor.y;

	with (obj_caterpillarchara) {
		if (name == "susie") {
			x = su_x;
			y = su_y;
		} else if (name == "noelle") {
			x = no_x;
			y = no_y;
		}

		scr_caterpillar_interpolate();
		visible = 1;
	}

	with (obj_actor)
		visible = 0;
};

burger_sing = function() {
	var start_x = burgerpants_marker.x + 8 + irandom(10);
	var start_y = burgerpants_marker.y + 10;
	var note_marker = scr_marker(start_x, start_y, spr_musical_notes_small);
	note_marker.depth = burgerpants_marker.depth - 10;
	note_marker.image_alpha = 0;
	var note_speed = 1;
	scr_lerp_var_instance(note_marker, "image_alpha", 0, 1, 10 * note_speed);
	scr_lerp_var_instance(note_marker, "x", start_x, start_x - 20 - irandom(10), 30 * note_speed);
	scr_lerp_var_instance(note_marker, "y", start_y, start_y - (30 + irandom(10)), 30 * note_speed);

	with (note_marker)
		scr_script_delayed(scr_lerp_var_instance, 11 * note_speed, id, "image_alpha", 1, 0, 10 * note_speed);

	scr_doom(note_marker, 61 * note_speed);
};

lose_control = function() {
	global.interact = 1;
	kr_actor.x = obj_mainchara.x;
	kr_actor.y = obj_mainchara.y;
	kr_actor.sprite_index = obj_mainchara.sprite_index;
	var su_x = 0;
	var su_y = 0;
	var su_sprite = -4;
	var no_x = 0;
	var no_y = 0;
	var no_sprite = -4;

	with (obj_caterpillarchara) {
		if (name == "susie") {
			su_x = x;
			su_y = y;
			su_sprite = sprite_index;
		} else if (name == "noelle") {
			no_x = x;
			no_y = y;
			no_sprite = sprite_index;
		}
	}

	su_actor.x = su_x;
	su_actor.y = su_y;
	su_actor.sprite_index = su_sprite;
	no_actor.x = no_x;
	no_actor.y = no_y;
	no_actor.sprite_index = no_sprite;

	with (obj_actor)
		visible = 1;

	with (obj_caterpillarchara)
		visible = 0;

	with (obj_mainchara)
		visible = 0;
};
