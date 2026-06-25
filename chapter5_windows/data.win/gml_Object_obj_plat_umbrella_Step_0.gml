event_inherited();

if (!init) {
	init = true;
	scr_plat_wallcast();
	hook = instance_create(x, y, obj_ralsei_hook);
	depth -= 350;

	with (hook) {
		sprite_index = other.sprite_index;
		image_index = 1;
		image_speed = 0;
		depth = other.depth - 1;
		menu_name = stringsetloc("Hang (Umbrella)", "obj_plat_umbrella_slash_Step_0_gml_17_0");
		owner = other;
		can_cut_down = other.can_cut_down;
		stick = true;
		hang_xoffset = 64;
		hang_yoffset = 80;
		image_xscale = other.image_xscale;
		image_yscale = other.image_yscale;
	}

	startdepth = depth;
	controller = instance_find(obj_plat_windcontroller_new, 0);
	true_winddir = controller.winddirection;
	true_windspeed = controller.strength;
}

if (x <= 0 || x >= room_width) {
	instance_destroy();
	exit;
}

if (y <= 0 || y >= room_height) {
	instance_destroy();
	exit;
}

var margin = 140;

if (x > (room_width + margin))
	x -= (room_width + (margin * 2));
else if (x < -margin)
	x += (room_width + (margin * 2));

if (min_x != -1)
	x = max(x, min_x);

if (max_x != -1)
	x = min(x, max_x);

if (global.pause_plat)
	exit;

weighed_down = hook.ralsei_ready;
var wind_hspeed = 0;
var wind_vspeed = 0;
var hang_speed = drop_speed;

if (wind_influenced && controller != -4 && controller.winddirection != -1) {
	true_winddir = scr_approach(true_winddir, controller.winddirection, 2);
	true_windspeed = scr_approach(true_windspeed, controller.strength, 0.05);
	var dir = true_winddir;
	var spd = true_windspeed * 2;
	wind_hspeed = lengthdir_x(spd, dir);
	wind_vspeed = 0;
	var wind_vspeed_modless = 0;
	wind_vspeed_modless = 0;

	if (wind_vspeed_modless < 0)
		hang_speed = -0.5 * wind_vspeed_modless;
}

timer++;

if (behaviour_mode == 0) {
	if (con == 0) {
		x = xstart + (sin((timer * 0.07) + (phase * 4)) * 40);
		vspeed = max(vspeed * 1.05, -16);
		reference_y += wind_vspeed;
		anchor_y += wind_vspeed;

		if (scr_trigcheck_ext("umbrella_fly_in_bg", self)) {
			con = 1;

			if (hook.ralsei_ready) {
				with (obj_plat_follower) {
					drop_off_platform_mode(true);
					vspeed = other.vspeed;

					with (obj_plat_player)
						vspeed = other.vspeed;
				}
			}

			hook._act.blocked = true;
			hook.visible = 0;
			scr_lerpvar("hspeed", 0, random_range(4, 6), 90, 1, "in");
			scr_lerpvar("vspeed", vspeed, 0, 120, 1, "in");
			scr_lerpvar("parallaxer", 0, 1, 90);
			scr_doom(self, 90);
		}
	}
} else if (behaviour_mode == 1) {
	var xsin = sin((timer * siner_freq * 0.03) + degtorad(siner_phase_offset_degrees)) * siner_amp;
	var ysin = (cos((timer * siner_freq * 0.03) + degtorad(siner_phase_offset_degrees)) * siner_amp * siner_circle_ratio) + (4 * sin(timer * 0.1));
	x = xstart + lengthdir_x(xsin, siner_angle) + lengthdir_y(ysin, siner_angle);
	y = ystart + lengthdir_y(xsin, siner_angle) + lengthdir_x(ysin, siner_angle);
}

hook.active = !is_background;

if (weighed_down) {
	targetheight = 0;
	var ral = -4;

	with (obj_plat_follower) {
		if (name == "ralsei") {
			ral = self;
			break;
		}
	}

	if (scr_plat_standing_on("kr", ral.platform))
		targetheight = 1;

	if (targetheight == 0)
		drop_speed = scr_approach(drop_speed, -5, 0.2);
	else
		drop_speed = scr_approach(drop_speed, 5, 0.2);
} else {
	drop_speed = lerp(drop_speed, -5, 0.1);
}

if (anchor_y < (reference_y - (20 * drop_speed)))
	drop_speed = max(drop_speed, (anchor_y - reference_y) * -0.05);
else if (anchor_y > ((reference_y + max_yoffset) - (20 * drop_speed)))
	drop_speed = min(drop_speed, (anchor_y - (reference_y + max_yoffset)) * -0.05);

anchor_y = clamp(anchor_y + drop_speed, reference_y, reference_y + max_yoffset);

if (weighed_down && anchor_y < (reference_y + 20))
	anchor_y = lerp(anchor_y, reference_y + 20, 0.1);

hook.newx = x + 40;
hook.newy = y + 80;

if (instance_exists(bullet_instance) && instance_exists(hook)) {
	can_hook = false;

	if (hook._act != -4) {
		hook._act.blocked = true;
		hook._actsu.blocked = true;
	}
}

if (can_hook) {
	if (hook._act != -4 && hook._act.blocked)
		blockedlerp += 0.1;
	else
		blockedlerp -= 0.1;
}

if (!hook_depth_init) {
	if (place_meeting(x, y, obj_plat_action_blocker))
		blockedlerp = 1;

	hook_depth_init = true;
}

if (hook._act != -4 && !can_hook)
	hook._act.blocked = true;

blockedlerp = clamp01(blockedlerp);

with (bullet_instance) {
	x = other.x + 40;
	y = other.y + 80;
	depth = other.depth - 2;

	if ((other.timer % 4) == 0 && scr_onscreen(self)) {
		with (scr_afterimage_monochrome(255, true)) {
			scr_lerpvar("image_xscale", image_xscale, image_xscale + 0.4, 4);
			scr_lerpvar("image_yscale", image_yscale, image_yscale + 0.4, 4);
			image_alpha = 0.5;
		}
	}
}
