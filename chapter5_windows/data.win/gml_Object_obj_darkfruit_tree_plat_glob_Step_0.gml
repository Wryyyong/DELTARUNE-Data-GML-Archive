if (state == 0) {
	image_angle = direction;
	var _floor = instance_place(x, y, obj_plat_floor);

	if (_floor != -4 && (bbox_bottom - vspeed) <= _floor.bbox_top) {
		var splashmarker = instance_create_depth(x, _floor.bbox_top, depth - 2, obj_animation);

		with (splashmarker) {
			sprite_index = spr_darkfruit_tree_fruit_glob_ground;
			image_speed = 1;
			scr_darksize();
		}

		instance_destroy();
	} else if (place_meeting(x, y, obj_plat_block)) {
		event_user(0);
	}
} else if (image_index == 4) {
	image_speed = 0.05;
} else {
	image_speed = 0.5;
}

if (place_meeting(x, y, obj_plat_player) || place_meeting(x, y, obj_plat_follower) || place_meeting(x, y, obj_plat_slash_hbx)) {
	var ff = instance_place(x, y, obj_plat_follower);

	if (ff && ff.name == "susie") {
		ff.image_index = 1;

		with (ff)
			scr_delay_var("image_index", 0, 4);
	}

	event_user(0);
}
