if (!init) {
	init = true;
	scr_plat_wallcast();
	hook = instance_create(x, y, obj_ralsei_hook);
	depth -= 350;

	with (hook) {
		sprite_index = other.sprite_index;
		image_index = 2;
		image_speed = 0;
		depth = other.depth - 1;
		menu_name = stringsetloc("Hookflower", "obj_plat_twirlflower_slash_Step_0_gml_14_0");
		owner = other;
		can_cut_down = other.can_cut_down;
		stick = true;
		hang_xoffset = 24;
		hang_yoffset = 120 * other.image_yscale;

		if (other.short) {
			sprite_index = spr_plat_twirlflower_short;
			hang_yoffset = 52 * other.image_yscale;
		}

		image_xscale = other.image_xscale;
		image_yscale = other.image_yscale;
		visible = array_get(scr_platswap_yscale(), 0) > 0.99;
	}

	startdepth = depth;

	if (place_meeting(x, y, obj_plat_action_blocker)) {
		blockedlerp = 1;
		depth += 1000;
	}

	controller = instance_find(obj_plat_windcontroller_new, 0);
	true_winddir = controller.winddirection;
	true_windspeed = (controller.strength - 1) * 2;
}

vspeed = 0;

if (can_loop) {
	var exitpos = -4;
	var enterpos = -4;
	var loop = false;

	with (obj_plat_loopboundary) {
		if (abs(y - other.y) < 400) {
			if (extflag == "leftedge") {
				enterpos = x;
				loop = loop || other.bbox_left < bbox_left;
			} else if (extflag == "rightedge") {
				exitpos = x;
				loop = loop || other.bbox_left > bbox_left;
			}
		}
	}

	if (loop) {
		var rw = abs(exitpos - enterpos);

		if (bbox_left > exitpos)
			x -= rw;
		else if (bbox_left < enterpos)
			x += rw;
	}
}

if (min_x != -1)
	x = max(x, min_x);

if (max_x != -1)
	x = min(x, max_x);

if (global.pause_plat)
	exit;

weighed_down = hook.ralsei_ready;
weighing_lerp = scr_approach(weighing_lerp, weighed_down, 4 / ralsei_yoffset);
var wind_hspeed = 0;
var wind_vspeed = 0;
var hang_speed = drop_speed;

if (wind_influenced && controller != -4 && controller.winddirection != -1) {
	true_winddir = scr_approach(true_winddir, controller.winddirection, 2);
	true_windspeed = scr_approach(true_windspeed, (controller.strength - 1) * 2, 0.05);
	var dir = true_winddir;
	var spd = true_windspeed * 2;
	wind_hspeed = lengthdir_x(spd, dir);
	wind_vspeed = 0;
	var wind_vspeed_modless = 0;
	wind_vspeed_modless = 0;

	if (wind_vspeed_modless < 0)
		hang_speed = -0.5 * wind_vspeed_modless;

	if (true_windspeed == 0)
		true_winddir = 90;
}

x += wind_hspeed;
reference_y += wind_vspeed;
anchor_y += wind_vspeed;
var now_reference = lerp(reference_y, reference_y + ralsei_yoffset, ease_inout_quad(weighing_lerp, 0, 1, 1));

if (weighed_down) {
	targetheight = 0;

	if (!is_culled) {
		var ral = -4;

		with (obj_plat_follower) {
			if (name == "ralsei") {
				ral = self;
				break;
			}
		}

		if (scr_plat_standing_on("kr", ral.platform) || scr_plat_standing_on("kr", plat))
			targetheight = 1;
	}

	if (targetheight == 0)
		drop_speed = scr_approach(drop_speed, -5, 0.1);
	else
		drop_speed = scr_approach(drop_speed, 5, 1);
} else {
	drop_speed = lerp(drop_speed, -5, 0.1);
}

if (anchor_y < (now_reference - (20 * drop_speed)))
	drop_speed = max(drop_speed, (anchor_y - now_reference) * -0.05);
else if (anchor_y > ((now_reference + max_yoffset) - (20 * drop_speed)))
	drop_speed = min(drop_speed, (anchor_y - (now_reference + max_yoffset)) * -0.05);

anchor_y = clamp(anchor_y + drop_speed, now_reference, now_reference + max_yoffset);

if (weighed_down && anchor_y < (now_reference + 20))
	anchor_y = lerp(anchor_y, now_reference + 20, 0.1);

var slump_siner = 0;

if (!is_culled && !weighed_down && scr_plat_standing_on("kr", plat)) {
	if (!was_slumped) {
		was_slumped = true;
		slump_timer = 0;
	}

	slump_y_off = scr_approach(slump_y_off, 8, 1);

	if (obj_plat_player.depth < startdepth)
		obj_plat_player.depth = startdepth - 400;
} else {
	was_slumped = false;
	slump_y_off = scr_approach(slump_y_off, 0, 1);
}

if (slump_timer >= 0) {
	slump_siner = sin(slump_timer / 2) * max(0, 4 - (0.1 * slump_timer));
	slump_timer++;
}

vspeed = clamp((anchor_y + slump_y_off + slump_siner) - y, -4, 4);
hook.newx = x;
hook.newy = y + (120 * image_yscale);

if (short)
	hook.newy = y + (67 * image_yscale);

image_index = floor((anchor_y - reference_y) / 5);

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
