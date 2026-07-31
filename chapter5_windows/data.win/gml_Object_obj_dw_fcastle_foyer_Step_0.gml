if (!init) {
	with (obj_shortcut_door)
		depth += 59;

	init = 1;

	with (obj_spotlight_blocker) {
		if (image_blend == c_red)
			x = xstart - 9999;

		if (other.con != 1 && image_blend == c_blue)
			x = xstart - 9999;
	}

	with (obj_castlereflect_manager) {
		add_reflection(1136);
		add_reflection(759);
		add_reflection(1205);
	}

	with (obj_shortcut_door)
		reflect_jump_y = -6;

	with (npc_sign) {
		autodepth = false;
		marker.depth = 87557;

		with (instance_create(marker.x, marker.y, obj_reflection)) {
			scr_spritematch(other.marker);
			depth = other.marker.depth + 10000;
			hitbox_height = 2;
			y += 36;
			y_offset = 0;
			fake_height = 0;
		}
	}

	var sprout = scr_genmarker("sprout");

	if (global.flag[1454] == 100) {
		with (obj_doorAny) {
			if (doorEntrance == 4)
				doorEntrance = 8;
		}
	}

	if (global.flag[1455] == 100) {
		with (obj_doorAny) {
			if (doorEntrance == 5)
				doorEntrance = 9;
		}
	}

	with (obj_solidenemy) {
		if (image_blend == c_red) {
			other.legsolid = id;
			x = -1000;
			break;
		}
	}

	if (global.plot < 435) {
		with (obj_climb_door) {
			if (doorRoom == room_dw_fcastle_top_intro)
				doorRoom = room_dw_fcastle_asgore;
		}
	}

	if (show_green)
		green_come_onscreen(true);

	surface_position_marker = scr_genmarker("bushsurface");
	sproutmarker = instance_create(sprout.x, sprout.y, obj_marker_fancy);

	with (sproutmarker) {
		draw_growing = -1;
		sprite_index = spr_fcastle_foyer_sprout;
		scr_darksize();
		scr_depth(self, -sprite_height - 16);

		draw_func = function() {
			if (draw_growing >= 0) {
				draw_sprite_part_ext(sprite_index, 0, 0, 0, sprite_get_width(sprite_index), sprite_get_height(sprite_index) * draw_growing, x - (0.5 * sprite_width), y - (sprite_height * draw_growing), image_xscale, image_yscale, image_blend, image_alpha);
			} else if (sprite_index == spr_fcastle_foyer_beanstalk_loop) {
				var yy = y;

				for (var i = 0; i < 4; i++) {
					draw_self();
					y -= (sprite_get_height(sprite_index) * image_yscale);
				}

				y = yy;
				draw_sprite_ext(spr_fcastle_foyer_beanstalk_bottom, 0, x + 8, y + 6, 2, 2, 0, c_white, image_alpha);
			} else {
				y -= 16;
				draw_self();
				y += 16;
			}
		};
	}

	var doormarker = scr_genmarker("door");
	door = instance_create(doormarker.x, doormarker.y, obj_foyer_fusuma_door);

	with (door) {
		scr_darksize();
		scr_depth();
		image_speed = 0;
	}
}

if (show_green && scr_trigcheck("green_retreat"))
	green_leave();

if (con == 1) {
	global.interact = 1;
	global.facing = 1;

	with (obj_climb_kris)
		camera = 0;

	with (obj_mainchara)
		cutscene = 1;

	camerax_set((0.5 * room_width) - 320);
	cameray_set(0);
	con = 2;
} else if (con == 2) {
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	con = 3;
	c_pannable(1);
	c_waitcustom();
	var krmarker1 = scr_heromarker("kr", "intro1");
	var ramarker1 = scr_heromarker("ra", "intro1");
	var sumarker1 = scr_heromarker("su", "intro1");
	var krmarker2 = scr_heromarker("kr", "up");
	var ramarker2 = scr_heromarker("ra", "up");
	var sumarker2 = scr_heromarker("su", "up");
	c_sel(kr);
	c_setxy(krmarker1[0] + 20, krmarker1[1] + 20);
	c_sprite(spr_kris_climb_new);
	c_autofacing(false);
	c_walkdirect(krmarker1[0] + 20, 1500, 30);
	c_sel(su);
	c_setxy(krmarker1[0] + 20, sumarker1[1] + 20);
	c_autofacing(false);
	c_sprite(spr_susie_climb);
	c_walkdirect(krmarker1[0] + 20, 1500, 45);
	c_sel(ra);
	c_setxy(krmarker1[0] + 20, ramarker1[1] + 20);
	c_sprite(spr_ralsei_climb);
	c_autofacing(false);
	c_walkdirect(krmarker1[0] + 20, 1500, 60);
	c_wait(30);
	c_sel(kr);
	c_snd_play(snd_wing);
	c_addxy(-20, -60);
	c_jump_sprite(krmarker2[0], krmarker2[1], 12, 30, spr_kris_jump_ball_fixed, spr_kris_climb_new);
	c_wait(15);
	c_customfunc(function() {
		with (obj_jump_to_point) {
			if (landsprite == spr_kris_climb_new)
				landsprite = spr_krisu_dark;
		}
	});
	c_sel(su);
	c_snd_play(snd_wing);
	c_addxy(-20, -60);
	c_jump_sprite(sumarker2[0], sumarker2[1], 12, 30, spr_susie_dw_jump_ball, spr_susie_climb);
	c_wait(15);
	c_customfunc(function() {
		with (obj_jump_to_point) {
			if (landsprite == spr_susie_climb)
				landsprite = spr_susieu_dark;
		}
	});
	c_sel(ra);
	c_snd_play(snd_wing);
	c_addxy(-20, -60);
	c_jump_sprite(ramarker2[0], ramarker2[1], 12, 30, spr_ralsei_jump_ball, spr_ralsei_climb);
	c_sel(kr);
	c_snd_play(snd_noise);
	c_sprite(spr_krisu_dark);
	c_wait(15);
	c_customfunc(function() {
		with (obj_jump_to_point) {
			if (landsprite == spr_ralsei_climb)
				landsprite = spr_ralsei_up;
		}
	});
	c_sel(su);
	c_snd_play(snd_noise);
	c_sprite(spr_susieu_dark);
	c_wait(15);
	c_sel(ra);
	c_snd_play(snd_noise);
	c_sprite(spr_ralsei_up);
	c_wait(15);
	c_snd_play(snd_locker);
	c_shake();
	c_customfunc(function(arg0) {
		arg0[0].image_index = 0;

		with (obj_spotlight_blocker) {
			if (image_blend == c_blue)
				x = xstart - 9999;
		}

		with (obj_castlereflect_manager)
			refresh_masking_surf();
	}, [trapdoormark]);
	c_wait(15);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\EE* The Dark Fountain must be up at the top.../", "obj_dw_fcastle_foyer_slash_Step_0_gml_210_0");
	c_msgnextloc("\\E2* Kris^1, let's figure out how to get there!/%", "obj_dw_fcastle_foyer_slash_Step_0_gml_211_0");
	c_talk_wait();
	c_wait(15);
	c_panobj_fancy(kr_actor, 30);
	c_wait(30);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_pannable(0);
	c_terminatekillactors();
}

if (con == 4 && !i_ex(obj_cutscene_master)) {
	global.interact = 0;
	obj_mainchara.cutscene = false;
	con = 4.1;
	layer_depth(trapdoor_layer, 1000150);
	scr_tempsave();

	with (obj_border_controller)
		show_border();
}

if (sproutcon == 1) {
	sprouttimer++;

	if (sprouttimer == 1) {
		scr_pan_lerp(sproutmarker.x - 320, sproutmarker.y - 300, 16);
		obj_mainchara.cutscene = 1;
		snd_play(snd_wing);
	}

	if (sprouttimer == 30) {
		snd_play(snd_heavyswing);
		snd_play(snd_glove_launch, 0.9, 0.7);
		snd_play(snd_whack_absurdlyloud, 0.3, 0.7);
		scr_shakescreen(6);
		sproutmarker.sprite_index = spr_fcastle_foyer_beanstalk;
		sproutmarker.draw_growing = 0.1;
		sproutmarker.image_xscale = 2;
		sproutmarker.image_yscale = 2;

		repeat (30) {
			var xx = sproutmarker.x + random_range(-14, 14);
			var yy = sproutmarker.y + random_range(-4, 4);

			with (instance_create(xx, yy, obj_marker)) {
				hspeed = x - other.sproutmarker.x;
				vspeed = random_range(-36, -8);
				depth = other.sproutmarker.depth - 100000;
				sprite_index = spr_pxwhite;
				gravity = 0.5;
				image_xscale = choose(2, 4, 6);
				image_yscale = image_xscale;
				image_blend = #E7A7D9;
				scr_doom(self, 180);
			}
		}

		scr_lerpvar_instance(sproutmarker, "draw_growing", sproutmarker.draw_growing, 1, 35, 1, "out");
	}

	if (sprouttimer >= 30 && sprouttimer < 65) {
		with (instance_create(sproutmarker.x + random_range(-60, 60), sproutmarker.y - 4, obj_animation)) {
			sprite_index = spr_shinobeetle_ow_dustcloud;
			vspeed = 1;
			image_blend = (irandom(1) == 1) ? #E7C1BF : #DFB5AB;
			image_xscale = random_range(0.4, 0.8);
			image_yscale = random_range(0.4, 0.8);
			image_speed = 0.5;
		}

		if (sprouttimer == 64) {
			with (instance_create(sproutmarker.xstart + 8, sproutmarker.ystart + 6, obj_marker)) {
				depth = other.sproutmarker.depth - 1;
				sprite_index = spr_fcastle_foyer_beanstalk_bottom;
				scr_darksize();
				scr_doom(self, 69);
			}
		}
	}

	if (sprouttimer == 100)
		scr_pan_to_obj(obj_mainchara, 16);

	if (sprouttimer >= 130)
		sproutcon = 2;
} else if (sproutcon == 2) {
	with (obj_wateringcan_pedestal_huge)
		explode();

	global.interact = 0;
	obj_mainchara.cutscene = false;

	with (obj_waterable_trigger)
		instance_destroy();

	sproutcon = 3;
	global.plot = max(global.plot, 430);
	sproutmarker.draw_growing = -1;
	sproutmarker.sprite_index = spr_fcastle_foyer_beanstalk_loop;
	var climbstarter = scr_genmarker("climbstarter");
	var climb = instance_create(climbstarter.x, climbstarter.y + 36, obj_climbstartertrig);
	var climbsolid = instance_create(climbstarter.x, climbstarter.y, obj_solidblocksized);

	with (climb) {
		image_xscale = 2;
		image_yscale = 0.1;
	}

	with (climbsolid) {
		image_xscale = 2;
		image_yscale = 1;
	}
}

if (sproutcon == 3) {
	if (i_ex(obj_climb_kris)) {
		sproutmarker.depth = door.depth - 100;

		with (sproutmarker)
			image_alpha = scr_approach(image_alpha, 1, 0.05);
	} else {
		with (door)
			scr_depth();

		with (sproutmarker) {
			scr_depth(self, -sprite_height);
			var targetalpha = 1;

			if (obj_mainchara.visible && obj_mainchara.depth > depth && obj_mainchara.bbox_right >= bbox_left && obj_mainchara.bbox_left <= bbox_right)
				targetalpha = 0.5;

			image_alpha = scr_approach(image_alpha, targetalpha, 0.05);
		}
	}
} else if (sproutcon < 1) {
	with (obj_wateringcan_pedestal_huge) {
		if (con > 0) {
			if (instance_exists(other.wet_zone) && other.wet_zone.image_alpha > 0) {
				with (other.sproutmarker)
					depth = (other.depth - 120) + 160;
			} else {
				with (other.sproutmarker)
					scr_depth(self, -sprite_height - 16);
			}
		}
	}

	sproutmarker.image_xscale = 2 + (sin(sprouttimer * sprouttimer * 0.02) * 0.1) + (0.01 * sprouttimer);
	sproutmarker.image_yscale = 2 + (sin((sprouttimer + 4) * (sprouttimer + 4) * 0.02) * 0.1) + (0.01 * sprouttimer);

	if (sprouttimer == 120) {
		sproutcon = 1;
		sprouttimer = 0;
		on_water_stop();

		with (obj_waterable_trigger)
			instance_destroy();

		with (obj_wateringcan_pedestal_huge)
			can_water = false;

		global.interact = 2;
	}
}

holding_watering_can = false;

with (obj_wateringcan_pedestal_huge)
	other.holding_watering_can = holding_huge_watering_can;

if (myinteract == 3) {
	if (!d_ex()) {
		global.interact = 0;
		myinteract = 0;

		with (obj_mainchara)
			onebuffer = 5;
	}
}

var holding_can = false;

with (obj_wateringcan_pedestal_huge)
	holding_can = holding_huge_watering_can;

if (instance_exists(obj_mainchara) && (right_bush_state < 1 || left_bush_state < 1)) {
	if (holding_can) {
		if (obj_mainchara.y >= center_bush.y && legsolid.x < 0) {
			legsolid.x = legsolid.xstart;

			if (right_bush_state == 1)
				scr_lerpvar("right_legs_scale", left_legs_scale, 2, 10, -1, "inout");
			else
				scr_lerpvar("left_legs_scale", left_legs_scale, 2, 10, -1, "inout");

			snd_play_flowery(229);
		}
	} else if (legsolid.x > 0) {
		legsolid.x = -1000;
		scr_lerpvar("left_legs_scale", left_legs_scale, 1, 10, 2, "inout");
		scr_lerpvar("right_legs_scale", right_legs_scale, 1, 10, 2, "inout");
	}
}

c_bush_legs_l.x = center_bush.x - (32 * left_legs_scale);
c_bush_legs_l.image_xscale = 2 * left_legs_scale;
c_bush_legs_l.image_yscale = 2 * (1 / left_legs_scale);
c_bush_legs_r.x = center_bush.x + (32 * right_legs_scale);
c_bush_legs_r.image_xscale = 2 * right_legs_scale;
c_bush_legs_r.image_yscale = 2 * (1 / right_legs_scale);

with (wet_zone) {
	image_alpha = scr_approach(image_alpha, 0, 0.02);

	if (image_alpha <= 0) {
		image_xscale = 0;
		image_yscale = 0;
	}
}

with (obj_wateringcan_pedestal_huge) {
	if (holding_huge_watering_can && !other.last_holding) {
		with (other) {
			trapdoormark.image_index = 1;
			trapdoormark2.image_index = 1;
			trapdoormark3.image_index = 1;

			with (obj_spotlight_blocker) {
				if (image_blend == c_red || image_blend == c_blue)
					x = xstart;
			}

			with (obj_castlereflect_manager)
				refresh_masking_surf();
		}
	} else if (other.last_holding && !holding_huge_watering_can) {
		with (other) {
			trapdoormark.image_index = 0;
			trapdoormark2.image_index = 0;
			trapdoormark3.image_index = 0;

			with (obj_spotlight_blocker) {
				if (image_blend == c_red || image_blend == c_blue)
					x = xstart - 9999;
			}

			with (obj_castlereflect_manager)
				refresh_masking_surf();
		}
	}

	other.last_holding = holding_huge_watering_can;
}
