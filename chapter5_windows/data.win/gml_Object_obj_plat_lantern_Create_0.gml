enum UnknownEnum {
	Value_0
}

event_inherited();
performs_culling_checks = true;
cull_buffer = 80;
lit = false;
image_speed = 0;
explodetimer = 0;
depthset = 0;
pre_existing_contents = -4;
glow_surface = -4;
glowcolor1 = 65535;
glowcolor2 = 4235519;
scr_plat_set_group(UnknownEnum.Value_0, true);
minigame = 0;
angle_offset = 0;
on_destroy = -4;
parallax_depth = 0;

if (is_marker)
	visible = 0;

timer_inc = 0;
flasher = -4;
x_timer = 0;
y_timer = 0;
z_timer = 0;
parallax_z = 0;

create_contents = function() {
	if (content_type == 1) {
		scr_plat_makecoins(x, y, -content_modifier, 90, 30, 6, 4, depth);
	} else if (content_type == 2) {
		if (pre_existing_contents != -4) {
			var marker = instance_create(x, y, obj_marker_fancy);

			with (marker) {
				scr_darksize();
				sprite_index = spr_pxwhite;
				scr_lerpvar("y", y, other.pre_existing_contents.y, 15, 1, "in");

				draw_func = function() {
					var ys = array_get(scr_platswap_yscale(), 1) * 2;
					var shinealpha = 0;
					var shinetimer = 0;
				};

				scr_doom(self, 15);
			}

			with (pre_existing_contents)
				scr_delay_var("visible", 1, 15);
		}
	}

	if (content_type == 3) {
	}

	if (content_type == 4) {
		with (instance_create_depth(x, y, depth, obj_plat_npc))
			waiting_initialization = other.content_modifier;
	}

	if (content_type == 5) {
		repeat (content_modifier) {
			with (instance_create_depth(x, y, depth, obj_plat_coin)) {
				friction = 0.5;
				is_pink = true;
				direction = random_range(0, 360);
				speed = random_range(6, 12);
				gravity = 1;
				flag = other.flag;
				flagbit = other.flagbit;
				collect_cooldown = 10;
				homing_on_player = true;
			}
		}
	}
};

if (content_type == 2) {
	var li = ds_list_create();
	collision_rectangle_list(bbox_left, bbox_top, bbox_right, room_height, obj_platswap_statue, false, true, li, false);

	for (var i = 0; i < ds_list_size(li); i++) {
		pre_existing_contents = ds_list_find_value(li, i);
		break;
	}

	ds_list_destroy(li);

	if (pre_existing_contents != -4)
		pre_existing_contents.visible = 0;
}

destroy_self = function() {
	for (var i = 0; i < 16; i++) {
		var xx = x;
		var yy = y;
		var paperscraps = instance_create_depth(xx, yy, depth + 1, obj_marker_fancy);

		with (paperscraps) {
			sprite_index = choose(spr_plat_paperscraps_1, spr_plat_paperscraps_2, spr_plat_paperscraps_3, spr_plat_paperscraps_4, spr_plat_paperscraps_5);
			image_speed = random_range(0.2, 0.25);
			direction = random_range(0, 360);
			speed = random_range(6, 16);
			image_blend = other.glowcolor2;

			step_func = function() {
				if (!global.pause_plat) {
					hspeed *= 0.92;

					if (abs(hspeed) < 6)
						vspeed = min(vspeed + 0.2, 2);
				}
			};

			var doomtime = random_range(60, 90);
			scr_lerpvar("image_alpha", 4, 0, doomtime);
			scr_doom(self, doomtime);
		}
	}

	if (explodetimer <= 0)
		create_contents();

	if (is_method(on_destroy))
		on_destroy();

	if (flag > 0 && content_type != 5)
		scr_flag_set_ext(flag, flagbit, 1);

	instance_destroy();
};

if (special == 1) {
	image_xscale = 1;
	image_yscale = 1;
}

if (content_type == 5) {
	sprite_index = spr_plat_lantern_pink;
	glowcolor1 = 16711935;
	glowcolor2 = 8388736;
}

if (flag > 0 && scr_flag_get_ext(flag, flagbit)) {
	if (content_type == 4) {
		with (instance_create_depth(x, y, depth, obj_plat_npc))
			waiting_initialization = other.content_modifier + 1;
	}

	instance_destroy();
}
