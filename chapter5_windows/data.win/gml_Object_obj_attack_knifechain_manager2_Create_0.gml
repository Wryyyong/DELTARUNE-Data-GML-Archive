with (obj_aqua_enemy)
	visible = false;

if (!audio_is_playing(snd_jump))
	snd_play(snd_jump);

scr_darksize();
first = true;
rope_counter = 0;
knife_list = ds_list_create();
knife_side = 0;
knife_direction = 90;
knife_offset = 40;
knife_distance = 20;
knife_number = 8;
knife_arc = 0.5;
knife_direction_goal = knife_direction;
knife_change_max = 5.5;
knife_x = x;
knife_y = y;
knife_range = 0;
im_done = false;
back_index = 4.5;
front_index = 4.5;
scr_lerpvar("x", x, scr_get_box(4) + 190, 12, 1, "out");
scr_lerpvar("y", y, scr_get_box(5) - 70, 12, 1, "out");
anchor_x = scr_get_box(4) + 190;
anchor_y = scr_get_box(5) - 70;
ax = 20;
ay = 0;

knife_setup = function(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
	knife_side = arg2;
	knife_direction = arg3;
	knife_direction_goal = knife_direction;
	knife_offset = arg4;
	knife_distance = arg5;
	knife_number = arg6;
	knife_arc = arg7;
	knife_x = arg0 + 40;
	knife_y = arg1 + 60;

	for (var a = 0; a < arg6; a++) {
		with (instance_create(arg0, arg1, obj_bullet_knife)) {
			depth = obj_growtangle.depth - 1;
			on_a_chain = true;
			scr_bullet_inherit_from(id, 822, -1, 3);
			damage = 109;

			if (global.encounterno == 220) {
				if (global.tempflag[51] > 7)
					damage -= 5;

				if (global.tempflag[51] > 8)
					damage -= 5;

				if (global.tempflag[51] > 9)
					damage -= 5;

				if (global.tempflag[51] > 10)
					damage -= 5;
			}

			grazed = 0;
			sprite_index = spr_attack_knifechain;
			scr_darksize();
			destroyonhit = false;
			knife_distance = 40;
			knife_distance_anchor = arg4 + (a * arg5);
			knife_distance_goal = knife_distance_anchor;
			knife_angle = arg3;
			side = arg2;
			ds_list_add(other.knife_list, id);
		}
	}

	alarm[0] = 16;
	alarm[3] = 16;
};

knife_swing = function(arg0, arg1, arg2 = true) {
	if (!audio_is_playing(snd_swing))
		snd_play_x(snd_swing, 0.75, 1.5);

	for (var a = 0; a < ds_list_size(knife_list); a++) {
		var cur_knife = ds_list_find_value(knife_list, a);

		with (cur_knife) {
			sprite_index = spr_attack_knifechain_spin;
			scr_script_delayed(scr_var, arg1 - 3, "sprite_index", spr_attack_knifechain);

			if (arg2) {
				if (side == 0) {
					if (other.knife_direction_goal == 215)
						scr_script_delayed(scr_var, arg1 - 3, "side", 1);
					else
						scr_script_delayed(scr_var, arg1 - 3, "side", -1);
				} else {
					scr_script_delayed(scr_var, arg1 - 3, "side", -side);
				}
			}
		}
	}

	scr_script_delayed(scr_var, arg1, "knife_direction_goal", arg0);
	scr_script_delayed(scr_lerpvar, arg1, "front_index", front_index, front_index + 5, 20, 1, "out");
	scr_script_delayed(scr_lerpvar, arg1, "back_index", back_index, back_index + 5, 20, 1, "out");
};

afterimage_manager = instance_create_depth(0, 0, obj_growtangle.depth - 2, obj_marker_fancy);

with (afterimage_manager) {
	master = other.id;
	afterimages = ds_list_create();

	draw_func = function() {
		for (var a = 0; a < ds_list_size(afterimages); a++) {
			array_set(ds_list_find_value(afterimages, a), 0, array_get(ds_list_find_value(afterimages, a), 0) - 0.13333333333333333);
			array_set(ds_list_find_value(afterimages, a), 1, array_get(ds_list_find_value(afterimages, a), 1) - (1/15));
			array_set(ds_list_find_value(afterimages, a), 2, array_get(ds_list_find_value(afterimages, a), 2) - 0.02333333333333333);

			if (array_get(ds_list_find_value(afterimages, a), 0) == 0) {
				ds_list_delete(afterimages, a);
				a--;
			}
		}

		for (var a = 0; a < ds_list_size(master.knife_list); a++) {
			var cur_knife = ds_list_find_value(master.knife_list, a);

			with (cur_knife) {
				if (sprite_index == spr_attack_knifechain && !other.master.alarm[3])
					ds_list_add(other.afterimages, [2, 1, 0.35, xprevious, yprevious, image_angle]);
			}
		}

		for (var a = 0; a < ds_list_size(afterimages); a++)
			draw_sprite_ext(spr_attack_knifechain, 0, array_get(ds_list_find_value(afterimages, a), 3), array_get(ds_list_find_value(afterimages, a), 4), array_get(ds_list_find_value(afterimages, a), 0), array_get(ds_list_find_value(afterimages, a), 1), array_get(ds_list_find_value(afterimages, a), 5), c_white, array_get(ds_list_find_value(afterimages, a), 2));
	};

	clean_func = function() {
		ds_list_destroy(afterimages);
	};
}
