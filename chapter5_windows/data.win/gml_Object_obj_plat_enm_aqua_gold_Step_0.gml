if (hp <= 0)
	exit;

event_inherited();
su_act.blocked = true;

if (!instance_exists(obj_plat_player)) {
	scr_flower_despwn();
	exit;
}

if (global.pause_plat) {
	scr_pause_alarms();
	exit;
}

image_speed = 0.25 + (0.02 * (999 - hp));

if (is_stunned)
	exit;

if (!can_attack)
	exit;

reteleport_timer += (1 + ((999 - hp) * 0.25));
var timerlimit = 45 + (2 * hp);
var attacklimit = 2 + floor(hp / 2);

if (hp < 998) {
	if (reteleport_timer >= 90) {
		if (vspeed == 0)
			vspeed = 4.1;

		vspeed -= 0.75;
		ystart += vspeed;

		if (y < (cameray() - 100)) {
			if (hp < 984) {
				scr_script_delayed(function() {
					scr_speaker("ralsei");
					msgsetloc(0, "\\Ey* Wow^1! That was so Gold!", "obj_plat_enm_aqua_gold_slash_Step_0_gml_41_0");
					scr_anyface_next("susie", "y");
					msgnextloc("\\Ey* Yea.../%", "obj_plat_enm_aqua_gold_slash_Step_0_gml_43_0");
					d_make_plat(false, 10);
				}, 60);
			}

			hp = 0;
			snd_play(snd_creepylaugh, 0.6, 0.9);
			scr_doom(id, 100);
		}
	}
}

if ((contimer % 8) == 0) {
	with (instance_create(random_range(bbox_left, bbox_right), random_range(bbox_top, bbox_bottom), obj_animation)) {
		scr_darksize();
		sprite_index = spr_bellsparkle;
		image_speed = 0.5;
	}
}

contimer += 1;

if (con == 2)
	evadecon = 0;

if (evadecon > 0) {
	evadetimer++;

	if (evadetimer == 1) {
		remx = x;
		remy = y;
	}

	var evade_ease = ease_out_quad(evadetimer / 10, 0, 1, 1);
	x = lerp(remx, remx + (12 * evadedirection), evade_ease);
	y = lerp(remy, remy - 4, evade_ease);

	if (evadetimer == 10)
		evadecon = 0;
}

x = xstart + (30 * sin((reteleport_timer * 0.1) + phase_offset));
y = ystart + (6 * sin((reteleport_timer * 0.3) + phase_offset));
