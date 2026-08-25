if (!init) {
	init = 1;
	towery = 919;
	cameray_set(array_get(scr_cameraideal(obj_mainchara.x, obj_mainchara.y), 1));

	with (obj_mainchara)
		visible = false;

	with (obj_caterpillarchara)
		visible = false;

	if (!instance_exists(obj_battlecontroller))
		scr_script_delayed(start_pan, 1);
}

towery.spin = 0;
timer += 1;

if (con == 0 && scr_trigcheck_ext("end", 1164)) {
	con = 1;
	timer = 0;
	scr_debug_print("end! transition to next scene.");
	global.interact = 1;
}

if (con == 1) {
	if (timer == 30) {
		scr_fadeout(30);

		with (obj_border_controller)
			hide_border(1/30);
	}

	if (timer == 60) {
		instance_create(0, 0, obj_persistentfadein);
		room_goto(room_dw_fcastle_flowerydash);
	}
}

var cs = -4;

with (obj_climbstarter) {
	if (y < 10000) {
		cs = self;
		break;
	}
}

if (scr_trigcheck_ext("area_" + string(last_area + 1), 1164)) {
	with (obj_cloud_controller_new) {
		minspeed = -0.05;
		maxspeed = -8;
	}

	with (obj_plat_cam_clampzone) {
		if (extflag == ("area_" + string(other.last_area + 1))) {
			var li = ds_list_create();
			var diffx = floor(((x + 20) - obj_climb_kris.x) / 40) * 40;

			if (collision_rectangle_list(0, bbox_top, 1000, bbox_bottom, obj_climb_climbable, false, true, li, false)) {
				for (var i = 0; i < ds_list_size(li); i++) {
					with (ds_list_find_value(li, i)) {
						x -= diffx;

						if (x < 0)
							x += 880;

						if (x >= 880)
							x -= 880;
					}
				}
			}

			ds_list_destroy(li);

			with (obj_rotating_tower_prebake_zone) {
				if (extflag == other.extflag) {
					x -= diffx;

					if (x < 0)
						x += 880;

					if (x >= 880)
						x -= 880;
				}
			}
		}
	}

	last_area++;
}

if (introcon == 1 && instance_exists(cs)) {
	introtimer++;

	if (introtimer == 1) {
		with (instance_create(camerax() + (0.5 * camerawidth()), array_get(scr_cameraideal(obj_mainchara.x, obj_mainchara.y), 1) - 100, obj_marker)) {
			other.kris_marker = id;
			scr_darksize();
			sprite_index = spr_kris_dw_plummet;
			image_yscale = -2;
			vspeed = -14;
			image_speed = 1;
		}

		with (obj_rotating_tower_controller_new) {
			rotation_con = 1;
			scr_lerpvar("anglelerp", 0, 1, 90, 2, "inout");
			scr_lerpvar("rotation_offset", rotation_offset, 0, 90, 2, "inout");
		}
	}

	if (introtimer <= 200) {
		var camlerp = ease_inout_quad(clamp01(introtimer / 120), 0, 1, 1);
		cameray_set(lerp(cy, 9466, camlerp));
	}

	if (instance_exists(kris_marker) && kris_marker.y < cs.y) {
		introcon = 2;
		introtimer = 0;
		kris_marker.sprite_index = spr_plat_kris_ball;
		kris_marker.gravity = 0.9;
	}
} else if (introcon == 2) {
	if (kris_marker.y >= cs.y) {
		snd_play(snd_grab);

		with (kris_marker) {
			global.interact = 0;
			instance_create(cs.x + 20, cs.y - 20, obj_climb_kris);
			instance_destroy();
		}

		with (obj_cloud_render_new) {
			image_alpha = 1;
			y -= 1850;
			distance_from_kris -= 1850;
		}

		with (obj_cloud_controller_new) {
			y -= 1850;
			minspeed = -0.05;
			maxspeed = -1;
		}

		introcon = 3;
	}
}
