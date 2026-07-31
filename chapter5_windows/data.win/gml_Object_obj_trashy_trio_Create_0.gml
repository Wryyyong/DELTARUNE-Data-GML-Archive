scr_enemy_object_init();
recruitcount = 1;
do_postturn = false;
box_extra = 0;
box_extra_counter = 0;
myattackchoice = 0;
grazepoints = 4;
timepoints = 4;
turns = -1;
fight_type = "trashy";
trashy_counter = -1;
nubert_counter = -1;
ball_counter = -1;
back = 0;
blocked_last_turn = false;
image_speed = 0.16666666666666666;
idlesprite = spr_nothing;
hurtsprite = spr_nothing;
sparedsprite = spr_nothing;
custom_draw_example = 0;
cantalk = true;
talked = 0;
talkmax = 90;

trashy_balloon = function(arg0 = x - 20, arg1 = y + 25) {
	if (i_ex(obj_balloon_queue)) {
		msgset_fromqueue();
	} else {
		global.typer = 50;
		talked = 1;
		talktimer = 0;
		rtimer = 0;
		return scr_enemyblcon(arg0, arg1, 10);
	}
};

trashy_balloon_control = function() {
	if ((button3_p() && talktimer > 15) || !instance_exists(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		if (i_ex(obj_balloon_queue))
			msgset_fromqueue();
	}
};

end_turn_action = function() {
	event_user(1);

	if (turns != 0) {
		switch (myattackchoice) {
			case 0:
				global.battlemsg[0] = s_trash_attack;
				break;

			case 1:
				global.battlemsg[0] = s_ball_attack;
				break;

			case 2:
				global.battlemsg[0] = s_nubert_attack;
				break;

			case 3:
			case 4:
				global.battlemsg[0] = s_trash_beam;
				break;
		}
	}

	if (blocked_last_turn) {
		global.battlemsg[0] = s_milk_spire;
		blocked_last_turn = false;
	}
};

nubert_marker = instance_create_depth(x + 90, y + 20, depth, obj_marker_fancy);
trashy_marker = instance_create_depth(x - 70, y - 12, depth, obj_marker_fancy);
ball_marker = instance_create_depth(x + 60, y - 15, depth, obj_marker_fancy);

with (ball_marker) {
	image_alpha = 0;
	scr_lerpvar("image_alpha", 0, 1, 15);
	master = other.id;
	timer = 0;
	timer_speed = 2;
	attack_timer = 0;
	throw_left = false;
	throw_right = false;
	factor = 1;
	state = "idle";
	point_center = [120, 120];
	point_foot_left = [120 + lengthdir_x(90, 255), 120 + lengthdir_y(90, 255)];
	point_foot_right = [120 + lengthdir_x(90, 285), 120 + lengthdir_y(90, 285)];
	point_knee_left = [0, 0];
	point_knee_right = [0, 0];
	point_torso = [point_center[0], point_center[1] - 30];
	point_head = [point_torso[0], point_torso[1]];
	point_shoulder_right = [point_torso[0], point_torso[1]];
	point_shoulder_left = [point_torso[0], point_torso[1]];
	point_hand_right = [0, 0];
	point_hand_left = [0, 0];
	point_ass_right = [0, 0];
	point_ass_left = [0, 0];
	p_c = [0, 0];
	p_fl = [0, 0];
	p_fr = [0, 0];
	p_kl = [0, 0];
	p_kr = [0, 0];
	p_t = [0, 0];
	p_h = [0, 0];
	p_sl = [0, 0];
	p_sr = [0, 0];
	p_hl = [0, 0];
	p_hr = [0, 0];
	p_al = [0, 0];
	p_ar = [0, 0];
	my_surface = -4;

	set_points = function() {
		if (state == "idle") {
			point_center[0] = 120;
			point_center[1] = 124 + (sin(timer * 0.1) * 2);
			point_foot_left = [120 + lengthdir_x(90, 255), 120 + lengthdir_y(90, 255)];
			point_foot_right = [120 + lengthdir_x(90, 285), 120 + lengthdir_y(90, 285)];
			point_ass_right = [point_center[0] + 10, point_center[1]];
			point_ass_left = [point_center[0] - 10, point_center[1]];
			point_torso = [point_center[0] + (cos(timer * 0.05) * 6), (point_center[1] - 25) + (sin(timer * 0.1) * 2)];
			var _shoulder_angle = sin(timer * 0.05) * 6;
			point_shoulder_right = [point_torso[0] + lengthdir_x(25, -10 - _shoulder_angle), point_torso[1] + lengthdir_y(25, -10 - _shoulder_angle)];
			point_shoulder_left = [point_torso[0] + lengthdir_x(25, 190 + _shoulder_angle), point_torso[1] + lengthdir_y(25, 190 + _shoulder_angle)];
			point_hand_right = [point_shoulder_right[0] + lengthdir_x(25, -40 - _shoulder_angle), point_shoulder_right[1] + lengthdir_y(25, -40 - _shoulder_angle)];
			point_hand_left = [point_shoulder_left[0] + lengthdir_x(25, 220 + _shoulder_angle), point_shoulder_left[1] + lengthdir_y(25, 220 + _shoulder_angle)];
			var _head_angle = 110 + (sin(timer * 0.05) * 10);
			point_head = [point_torso[0] + lengthdir_x(30, _head_angle), point_torso[1] + lengthdir_y(30, _head_angle)];
			var _angle = point_direction(point_center[0], point_center[1], point_foot_left[0], point_foot_left[1]);
			var _knee_angle = radtodeg(-arccos(clamp((point_distance(point_center[0], point_center[1], point_foot_left[0], point_foot_left[1]) * 0.5) / 45, -1, 1)));
			point_knee_left = [point_center[0] + lengthdir_x(45, _angle + _knee_angle), point_center[1] + lengthdir_y(45, _angle + _knee_angle)];
			_angle = point_direction(point_center[0], point_center[1], point_foot_right[0], point_foot_right[1]);
			_knee_angle = radtodeg(arccos(clamp((point_distance(point_center[0], point_center[1], point_foot_right[0], point_foot_right[1]) * 0.5) / 45, -1, 1)));
			point_knee_right = [point_center[0] + lengthdir_x(45, _angle + _knee_angle), point_center[1] + lengthdir_y(45, _angle + _knee_angle)];
		}

		if (state == "throw") {
			point_center[0] = 80;
			point_center[1] = 138 + (sin(timer * 0.1) * 4);
			point_ass_right = [point_center[0] + 10, point_center[1]];
			point_ass_left = [point_center[0] - 10, point_center[1]];
			point_torso = [point_center[0] + (cos(timer * 0.05) * 4) + lengthdir_x(12, 180), (point_center[1] - 25) + (sin(timer * 0.1) * 2) + lengthdir_y(4, 180)];
			var _shoulder_angle = attack_timer * 16;
			point_shoulder_right = [point_torso[0] + lengthdir_x(18, _shoulder_angle), point_torso[1] + lengthdir_y(18, _shoulder_angle)];
			point_shoulder_left = [point_torso[0] + lengthdir_x(18, 180 + _shoulder_angle), point_torso[1] + lengthdir_y(18, 180 + _shoulder_angle)];
			point_hand_right = [point_shoulder_right[0] + lengthdir_x(25, -40 + _shoulder_angle), point_shoulder_right[1] + lengthdir_y(25, -40 + _shoulder_angle)];
			point_hand_left = [point_shoulder_left[0] + lengthdir_x(25, 140 + _shoulder_angle), point_shoulder_left[1] + lengthdir_y(25, 140 + _shoulder_angle)];
			var _head_angle = 110 + (sin(timer * 0.05) * 10);
			point_head = [point_torso[0] + lengthdir_x(30, _head_angle), point_torso[1] + lengthdir_y(30, _head_angle)];
			var _angle = point_direction(point_center[0], point_center[1], point_foot_left[0], point_foot_left[1]);
			var _knee_angle = radtodeg(-arccos(clamp((point_distance(point_center[0], point_center[1], point_foot_left[0], point_foot_left[1]) * 0.5) / 45, -1, 1)));
			point_knee_left = [point_center[0] + lengthdir_x(45, _angle + _knee_angle), point_center[1] + lengthdir_y(45, _angle + _knee_angle)];
			_angle = point_direction(point_center[0], point_center[1], point_foot_right[0], point_foot_right[1]);
			_knee_angle = radtodeg(-arccos(clamp((point_distance(point_center[0], point_center[1], point_foot_right[0], point_foot_right[1]) * 0.5) / 45, -1, 1)));
			point_knee_right = [point_center[0] + lengthdir_x(45, _angle + _knee_angle), point_center[1] + lengthdir_y(45, _angle + _knee_angle)];
			point_foot_left = [(120 + lengthdir_x(90, 255)) - 40, 120 + lengthdir_y(90, 255)];
			point_foot_right = [120 + lengthdir_x(90, 285), 120 + lengthdir_y(90, 285)];

			if (attack_timer >= 12) {
				if (((_shoulder_angle - 40) % 360) >= 48 && throw_left) {
					throw_left = false;
					snd_play(motor_upper_2_bc);

					with (instance_create((x - 142) + point_hand_right[0], (y - 138) + point_hand_right[1], obj_bullet_ballperson)) {
						scr_bullet_inherit_from(id, 962);
						image_speed = 0;
						hspeed = -(3 + (sin(random(1.5707963267948966)) * 7.5));
						vspeed = -8;
						gravity_direction = 270;
						gravity = 0.4;
					}
				}
			}

			if (((_shoulder_angle - 40) % 360) < 48 && !throw_left)
				throw_left = true;

			if (attack_timer > 10 && (attack_timer % 2) == 0) {
				with (instance_create_depth((x - 142) + point_hand_right[0], (y - 138) + point_hand_right[1], depth - 1, obj_marker_fancy)) {
					scr_lerpvar("image_alpha", 1, 0, 8);
					scr_doom(id, 8);

					draw_func = function() {
						draw_sprite_ext(spr_ballperson_battle, 0, x, y, 2, 2, 0, image_blend, image_alpha);
						d3d_set_fog(true, c_white, 0, 1);
						draw_sprite_ext(spr_ballperson_battle, 0, x, y, 2, 2, 0, image_blend, image_alpha);
						d3d_set_fog(false, c_white, 0, 1);
					};
				}

				with (instance_create_depth((x - 142) + point_hand_left[0], (y - 138) + point_hand_left[1], depth + 1, obj_marker_fancy)) {
					scr_lerpvar("image_alpha", 1, 0, 8);
					scr_doom(id, 8);

					draw_func = function() {
						draw_sprite_ext(spr_ballperson_battle, 0, x, y, 2, 2, 0, image_blend, image_alpha);
						d3d_set_fog(true, c_white, 0, 1);
						draw_sprite_ext(spr_ballperson_battle, 0, x, y, 2, 2, 0, image_blend, image_alpha);
						d3d_set_fog(false, c_white, 0, 1);
					};
				}
			}
		}
	};

	approach_points = function() {
		p_c[0] = scr_approach(p_c[0], point_center[0], abs(p_c[0] - point_center[0]) * factor);
		p_c[1] = scr_approach(p_c[1], point_center[1], abs(p_c[1] - point_center[1]) * factor);
		p_fl[0] = scr_approach(p_fl[0], point_foot_left[0], abs(p_fl[0] - point_foot_left[0]) * factor);
		p_fl[1] = scr_approach(p_fl[1], point_foot_left[1], abs(p_fl[1] - point_foot_left[1]) * factor);
		p_fr[0] = scr_approach(p_fr[0], point_foot_right[0], abs(p_fr[0] - point_foot_right[0]) * factor);
		p_fr[1] = scr_approach(p_fr[1], point_foot_right[1], abs(p_fr[1] - point_foot_right[1]) * factor);
		p_al[0] = scr_approach(p_al[0], point_ass_left[0], abs(p_al[0] - point_ass_left[0]) * factor);
		p_al[1] = scr_approach(p_al[1], point_ass_left[1], abs(p_al[1] - point_ass_left[1]) * factor);
		p_ar[0] = scr_approach(p_ar[0], point_ass_right[0], abs(p_ar[0] - point_ass_right[0]) * factor);
		p_ar[1] = scr_approach(p_ar[1], point_ass_right[1], abs(p_ar[1] - point_ass_right[1]) * factor);
		p_t[0] = scr_approach(p_t[0], point_torso[0], abs(p_t[0] - point_torso[0]) * factor);
		p_t[1] = scr_approach(p_t[1], point_torso[1], abs(p_t[1] - point_torso[1]) * factor);
		p_sl[0] = scr_approach(p_sl[0], point_shoulder_left[0], abs(p_sl[0] - point_shoulder_left[0]) * factor);
		p_sl[1] = scr_approach(p_sl[1], point_shoulder_left[1], abs(p_sl[1] - point_shoulder_left[1]) * factor);
		p_sr[0] = scr_approach(p_sr[0], point_shoulder_right[0], abs(p_sr[0] - point_shoulder_right[0]) * factor);
		p_sr[1] = scr_approach(p_sr[1], point_shoulder_right[1], abs(p_sr[1] - point_shoulder_right[1]) * factor);
		p_hl[0] = scr_approach(p_hl[0], point_hand_left[0], abs(p_hl[0] - point_hand_left[0]) * factor);
		p_hl[1] = scr_approach(p_hl[1], point_hand_left[1], abs(p_hl[1] - point_hand_left[1]) * factor);
		p_hr[0] = scr_approach(p_hr[0], point_hand_right[0], abs(p_hr[0] - point_hand_right[0]) * factor);
		p_hr[1] = scr_approach(p_hr[1], point_hand_right[1], abs(p_hr[1] - point_hand_right[1]) * factor);
		p_h[0] = scr_approach(p_h[0], point_head[0], abs(p_h[0] - point_head[0]) * factor);
		p_h[1] = scr_approach(p_h[1], point_head[1], abs(p_h[1] - point_head[1]) * factor);
		p_kl[0] = scr_approach(p_kl[0], point_knee_left[0], abs(p_kl[0] - point_knee_left[0]) * factor);
		p_kl[1] = scr_approach(p_kl[1], point_knee_left[1], abs(p_kl[1] - point_knee_left[1]) * factor);
		p_kr[0] = scr_approach(p_kr[0], point_knee_right[0], abs(p_kr[0] - point_knee_right[0]) * factor);
		p_kr[1] = scr_approach(p_kr[1], point_knee_right[1], abs(p_kr[1] - point_knee_right[1]) * factor);
	};

	set_points();
	approach_points();

	step_func = function() {
		attack_timer++;
		timer += timer_speed;
		set_points();
		approach_points();
	};

	draw_func = function() {
		if (!surface_exists(my_surface))
			my_surface = surface_create(240, 240);

		surface_set_target(my_surface);
		draw_clear_alpha(c_white, 0);
		var _xoff = -22;
		var _yoff = -18;
		draw_sprite_ext(spr_ballperson_battle, 0, p_hl[0] + _xoff, p_hl[1] + _yoff, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle, 0, p_sl[0] + _xoff, p_sl[1] + _yoff, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle, 0, (p_fl[0] * 0.75) + (p_kl[0] * 0.25) + _xoff, (p_fl[1] * 0.75) + (p_kl[1] * 0.25) + _yoff, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle, 0, (p_fl[0] * 0.25) + (p_kl[0] * 0.75) + _xoff, (p_fl[1] * 0.25) + (p_kl[1] * 0.75) + _yoff, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle, 0, (p_kl[0] * 0.75) + (p_al[0] * 0.25) + _xoff, (p_kl[1] * 0.75) + (p_al[1] * 0.25) + _yoff, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle, 0, (p_kl[0] * 0.25) + (p_al[0] * 0.75) + _xoff, (p_kl[1] * 0.25) + (p_al[1] * 0.75) + _yoff, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle, 0, p_c[0] + _xoff, (p_c[1] + _yoff) - 5, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle, 0, p_t[0] + _xoff, p_t[1] + _yoff, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle_wig, 0, p_h[0] + _xoff, p_h[1] + _yoff, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle, 0, (p_ar[0] * 0.75) + (p_kr[0] * 0.25) + _xoff, (p_ar[1] * 0.75) + (p_kr[1] * 0.25) + _yoff, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle, 0, (p_ar[0] * 0.25) + (p_kr[0] * 0.75) + _xoff, (p_ar[1] * 0.25) + (p_kr[1] * 0.75) + _yoff, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle, 0, (p_kr[0] * 0.75) + (p_fr[0] * 0.25) + _xoff, (p_kr[1] * 0.75) + (p_fr[1] * 0.25) + _yoff, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle, 0, (p_kr[0] * 0.25) + (p_fr[0] * 0.75) + _xoff, (p_kr[1] * 0.25) + (p_fr[1] * 0.75) + _yoff, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle, 0, p_sr[0] + _xoff, p_sr[1] + _yoff, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_ballperson_battle, 0, p_hr[0] + _xoff, p_hr[1] + _yoff, 2, 2, 0, c_white, 1);
		surface_reset_target();
		var _off = 0;

		if (image_xscale == -1)
			_off = 240;

		draw_surface_ext(my_surface, (x - 120) + _off, y - 120, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

		if (master.flash == 1) {
			d3d_set_fog(true, image_blend, 0, 0);
			draw_surface_ext(my_surface, x - 120, y - 120, image_xscale, 1, 0, c_white, (-cos(master.fsiner / 5) * 0.4) + 0.6);
			d3d_set_fog(false, c_black, 0, 0);
		}
	};

	clean_func = function() {
		if (surface_exists(my_surface))
			surface_free(my_surface);
	};
}

with (trashy_marker) {
	master = other.id;
	idlesprite = spr_npc_trashy;
	hurtsprite = spr_npc_trashy;
	sparedsprite = spr_npc_trashy;
	image_xscale = 2;
	image_yscale = 2;
	image_alpha = 0;
	scr_lerpvar("image_alpha", 0, 1, 15);
	counter = 0;
	super_counter = 0;
	image_speed = 0.16666666666666666;
	siner = 0;

	draw_func = function() {
		if (!visible)
			exit;

		if (i_ex(master)) {
			if (master.state == 0 || master.state == 3) {
				siner += image_speed;
				var thissprite = idlesprite;
				draw_sprite_ext(thissprite, siner, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

				if (master.flash == 1)
					draw_sprite_ext_flash(thissprite, siner, x, y, image_xscale, image_yscale, image_angle, image_blend, (-cos(master.fsiner / 5) * 0.4) + 0.6);
			}
		}
	};
}

with (nubert_marker) {
	master = other.id;
	idlesprite = spr_npc_nubert_super_burrow;
	hurtsprite = spr_npc_nubert_super_burrow;
	sparedsprite = spr_npc_nubert_super_burrow;
	image_xscale = 2;
	image_yscale = 2;
	image_alpha = 0;
	scr_lerpvar("image_alpha", 0, 1, 15);
	image_speed = 0;
	image_goal = 0;
	siner = 0;

	draw_func = function() {
		if (idlesprite != spr_npc_nubert_super)
			siner = scr_approach(siner, image_goal, 0.5);

		if (i_ex(master)) {
			if (master.state == 0 || master.state == 3) {
				siner += image_speed;
				var thissprite = idlesprite;
				draw_sprite_ext(thissprite, siner, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

				if (master.flash == 1)
					draw_sprite_ext_flash(thissprite, siner, x, y, image_xscale, image_yscale, image_angle, image_blend, (-cos(master.fsiner / 5) * 0.4) + 0.6);
			}
		}
	};
}

s_trash_attack = stringsetloc("* The air crackles with something. But it smells bad, so you ignore it...", "obj_trashy_trio_slash_Create_0_gml_265_0");
s_trash_beam = stringsetloc("* Trashy's hands glow a strange color...^2 seems irrelevant though...", "obj_trashy_trio_slash_Create_0_gml_266_0");
s_ball_attack = stringsetloc("* You felt lightheaded. You see rhythmically bouncing balls.", "obj_trashy_trio_slash_Create_0_gml_267_0");
s_nubert_attack = stringsetloc("* Your vision expands. The world moves up around you.", "obj_trashy_trio_slash_Create_0_gml_268_0");
s_milk_spire = stringsetloc("* Damage absorbed by Milk Spire.", "obj_trashy_trio_slash_Create_0_gml_269_0");
s_trashy_1 = stringsetloc("The three of us&have been neglected&long enough...!/%", "obj_trashy_trio_slash_Create_0_gml_494_0");
s_trashy_1b = stringsetloc("It's time for you&to see our true&power.../%", "obj_trashy_trio_slash_Create_0_gml_495_0");
s_trashy_1c = stringsetloc("... as the most&popular trio in&town!!/%", "obj_trashy_trio_slash_Create_0_gml_496_0");
s_trashy_2 = stringsetloc("Even though we&never interacted,&our spirit unites&us, hyuk!/%", "obj_trashy_trio_slash_Create_0_gml_274_0");
s_trashy_3 = stringsetloc("One man's Trashy&is another man's^2&...&Treasurey!/%", "obj_trashy_trio_slash_Create_0_gml_275_0");
s_ball_1 = stringsetloc("I am more than&just a ball...&I'm THE ball./%", "obj_trashy_trio_slash_Create_0_gml_277_0");
s_ball_2 = stringsetloc("Imagination&is power!/%", "obj_trashy_trio_slash_Create_0_gml_278_0");
s_ball_3 = stringsetloc("Ball to the&ground!/%", "obj_trashy_trio_slash_Create_0_gml_279_0");
s_nubert_1 = stringsetloc("Move up together,&and one day&you'll reach&the peak./%", "obj_trashy_trio_slash_Create_0_gml_281_0");
s_nubert_2 = stringsetloc("Nubert's goin'&further beyond./%", "obj_trashy_trio_slash_Create_0_gml_282_0");
s_nubert_3 = stringsetloc("... but Nubert&hasn't even gone&times ten./%", "obj_trashy_trio_slash_Create_0_gml_283_0");
s_cleanup = stringsetloc("* You used CLEAN UP! Remove trash with BROOM!/%", "obj_trashy_trio_slash_Create_0_gml_286_0");
s_layup = stringsetloc("* You used LAY UP! Get bullets through the hoop!/%", "obj_trashy_trio_slash_Create_0_gml_287_0");
s_moveup = stringsetloc("* You used MOVE UP! The battlefield extends!/%", "obj_trashy_trio_slash_Create_0_gml_288_0");
s_post_1 = stringsetloc("Hey, hey HEY!/%", "obj_trashy_trio_slash_Create_0_gml_291_0");
s_post_2 = stringsetloc("I THOUGHT I&heard someone&misusing the&BATTAT motif!!/%", "obj_trashy_trio_slash_Create_0_gml_292_0");

if (os_type == os_switch2)
	s_post_2 = stringsetloc("I THOUGHT I&heard someone&misusing the&AIR WAVES motif!!/%", "obj_trashy_trio_slash_Create_0_gml_529_0");

s_post_3 = stringsetloc("What's all this&about being the&most popular trio!?/%", "obj_trashy_trio_slash_Create_0_gml_293_0");
s_post_4 = stringsetloc("Well, uh.../%", "obj_trashy_trio_slash_Create_0_gml_295_0");
s_post_5 = stringsetloc("Get 'em,&guys!!!/%", "obj_trashy_trio_slash_Create_0_gml_297_0");
s_post_6 = stringsetloc("Well, guess&the battle's&over!^1&See ya!/%", "obj_trashy_trio_slash_Create_0_gml_299_0");
s_post_7 = stringsetloc("We sure showed&dat trio, huh,&boss!?/%", "obj_trashy_trio_slash_Create_0_gml_301_0");
s_post_8 = stringsetloc("Umm,^1 did someone&say.../%", "obj_trashy_trio_slash_Create_0_gml_303_0");
s_post_9 = stringsetloc("\"Trio\"?/%", "obj_trashy_trio_slash_Create_0_gml_304_0");
s_post_10 = stringsetloc("Wh.../%", "obj_trashy_trio_slash_Create_0_gml_306_0");
s_post_11 = stringsetloc("Because if&you're a throuple/%", "obj_trashy_trio_slash_Create_0_gml_531_0_b");
s_post_11b = stringsetloc("we'll have to&stop you.../%", "obj_trashy_trio_slash_Create_0_gml_532_0_b");
s_post_12 = stringsetloc("And I'll Assiste./%", "obj_trashy_trio_slash_Create_0_gml_310_0");
s_post_13 = stringsetloc("I think...^2&I need some&alone time./%", "obj_trashy_trio_slash_Create_0_gml_312_0");
s_post_14 = stringsetloc("Me too./%", "obj_trashy_trio_slash_Create_0_gml_314_0");
s_post_15 = stringsetloc("Yes,&me too./%", "obj_trashy_trio_slash_Create_0_gml_315_0");
s_post_16 = stringsetloc("Yea, same./%", "obj_trashy_trio_slash_Create_0_gml_316_0");
s_post_17 = stringsetloc(":)/%", "obj_trashy_trio_slash_Create_0_gml_317_0");
s_post_18 = stringsetloc(".../%", "obj_trashy_trio_slash_Create_0_gml_319_0");
s_post_19 = stringsetloc("Letteth us call&it a \"Tie\"./%", "obj_trashy_trio_slash_Create_0_gml_320_0");
s_sim_sus_1 = stringsetloc("* Susie licks a chip bag clean!", "obj_trashy_trio_slash_Create_0_gml_526_0");
s_sim_sus_2 = stringsetloc("* Susie does a biiiig stretch!", "obj_trashy_trio_slash_Create_0_gml_527_0");
s_sim_sus_3 = stringsetloc("* Susie dribbles!", "obj_trashy_trio_slash_Create_0_gml_528_0");
s_sim_ral_1 = stringsetloc("* Ralsei cleans a milk carton!", "obj_trashy_trio_slash_Create_0_gml_530_0");
s_sim_ral_2 = stringsetloc("* Ralsei floats up slightly!", "obj_trashy_trio_slash_Create_0_gml_531_0");
s_sim_ral_3 = stringsetloc("* Ralsei misses a free throw!", "obj_trashy_trio_slash_Create_0_gml_532_0");
end_turn_action();
