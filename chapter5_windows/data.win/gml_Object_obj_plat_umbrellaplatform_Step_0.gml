if (!init) {
	scr_plat_depthcast();
	init = 1;

	if (can_hook) {
		hook = instance_create(x, y, obj_ralsei_hook);

		with (hook) {
			sprite_index = spr_npc_umbrellayokai_center_green;
			image_speed = 0;
			depth = other.depth - 1;
			menu_name = stringsetloc("Hang (Umbrella)", "obj_plat_umbrellaplatform_slash_Step_0_gml_14_0");
			menu_desc = stringsetloc("If it hooks, I can hang!", "obj_plat_umbrellaplatform_slash_Step_0_gml_15_0");
			owner = other;
			can_cut_down = other.can_cut_down;
			stick = true;
			hang_xoffset = 30;
			hang_yoffset = -14;
			image_xscale = other.image_xscale;
			image_yscale = other.image_yscale;
		}
	}
}

if (global.pause_plat)
	exit;

if (con == 0)
	image_index = 1;

if (wobble_timer > 0) {
	var angle = degtorad(wobble_timer * 20);
	image_xscale = xscale + (0.2 * sin(angle));
	image_yscale = yscale - (0.2 * sin(angle));
	messagecon = 2;

	with (messagebubble)
		instance_destroy();

	wobble_timer += 2;

	if (is_standing_on) {
		with (obj_plat_player) {
			can_jump = false;
			state = 1;
			attacking = 0;
			hspeed = 0;
			sprite_index = spr_kris_plat_land;
			land_anim = true;
			jumpbuffer = -1;
			image_speed = 0;
			jumpsquat = 0;
			key_jump = false;
			press_jump = false;
		}
	}

	if (is_standing_on) {
		with (obj_plat_player) {
			scr_get_inputs(true);

			if (press_jump || key_jump)
				other.high_jump = true;
		}

		if (angle >= 3.9269908169872414) {
			con = 1;
			timer = 0;

			with (obj_plat_player) {
				other.spawn_player_particles = true;

				if (dashing)
					dashing = false;

				state = 0;

				if (other.high_jump) {
					vspeed = -30;

					with (other)
						play_wing_snd(10);

					other.intense = true;
				} else {
					vspeed = -20;

					with (other)
						play_wing_snd(5);

					other.intense = false;
				}

				can_jump = true;
				snd_play(snd_petaldrain, 1, 1.25);
			}
		}
	}

	if (angle >= (2 * pi)) {
		wobble_timer = 0;
		image_xscale = xscale;
		image_yscale = yscale;
	}
} else if (is_standing_on && !was_standing_on) {
	wobble_timer = 1;
	was_standing_on = true;
}

if (i_ex(obj_plat_player)) {
	if (is_standing_on)
		obj_plat_player.hspeed = 0;
	else
		high_jump = 0;
}

if (instance_exists(hook)) {
	var weighed_down = hook.ralsei_ready;

	if (weighed_down && can_be_overwhelmed) {
		stressed_timer += 1;

		if (stressed_timer == 1)
			sprite_index = spr_npc_umbrellayokai_concerned_green;

		if (stressed_timer == 120) {
			con = 1;
			on_umbrella_hit();
			timer = 0;
		}
	} else {
		if (con == 0 && sprite_index == spr_npc_umbrellayokai_concerned_green)
			sprite_index = spr_npc_umbrellayokai_center_green;

		stressed_timer = 0;
	}

	if (con == 1) {
		with (obj_plat_follower) {
			if (name == "ralsei" && weighed_down)
				ralsei_fall_down(60);
		}
	}
}

if (!is_standing_on && was_standing_on) {
	with (obj_plat_player) {
		state = 0;
		can_jump = true;
	}
}

if (con > 0 && con < 1) {
	timer++;

	if (timer == 1) {
		sprite_index = spr_npc_umbrellayokai_laugh;
		image_speed = 0.25;
	}

	if (timer >= 60) {
		sprite_index = spr_npc_umbrellayokai_center;
		image_speed = 0;
		image_index = 1;
		con = 0;
	}
}

if (con == 1) {
	timer++;

	if (timer == 1) {
		sprite_index = spr_npc_umbrellayokai_flyaway_center;
		image_speed = 0.5;
	}

	if (timer >= max(10, 15 + (30 * intense))) {
		sprite_index = spr_npc_umbrellayokai_center;
		image_speed = 0;
		image_index = 1;
		con = 0;
	}
}

if (spawn_player_particles) {
	with (obj_plat_player) {
		var angle = point_direction(0, 0, hspeed, vspeed);

		for (var i = 1; i < 4; i++) {
			with (instance_create(other.x, bbox_bottom, obj_animation)) {
				sprite_index = spr_plat_cloudplatform_fx;
				image_speed = 0.75 - (0.1 * i);
				depth = other.depth - 1;
				image_angle = 90 + angle;
				scr_lerpvar("image_xscale", i, i + 1, 6 + i, 1, "out");
			}
		}

		other.spawn_player_particles = false;
	}
}

if (con == 0 && place_meeting(x, y, obj_plat_hbx)) {
	con = 1;
	intense = -1;
	timer = 0;
	on_umbrella_hit(self);
	var ptch = 1.5;

	with (instance_create(x, y - 40, obj_animation)) {
		sprite_index = spr_plat_cloudplatform_fx;
		image_speed = 0.5;
		depth = other.depth - 1;
		image_angle = 0;
		direction = 0;
		image_alpha = 0.5;
		image_blend = make_color_hsv((255 * other.pitch) / 6, 255, 255);
		scr_lerpvar("image_xscale", 1, 2, 8, 1, "out");
	}

	repeat (pitch) {
		ptch *= 1.059;
		ptch *= 1.059;
	}

	snd_play(snd_sparkle_glock, 1, ptch);
}
