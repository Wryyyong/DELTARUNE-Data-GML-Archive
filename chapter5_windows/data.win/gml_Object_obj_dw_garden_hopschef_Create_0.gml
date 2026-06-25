con = 0;
timer = 0;
init = 0;
siner = 0;
turnofflayers("CUT");
turnofflayers("DEBUG");
turnofflayers("NPCs");
HOPSCHEF_PROGRESS_FLAG = 1399;
SCORE_FLAG = 1858;
HI_SCORE_BIT = 0;
BREAD_BIT = 0;
TEXT_BIT = 1;
exit_barrier = -4;
scr_flag_set_ext(1878, 0, 1);
_PROGRESS_INTRO_SEEN = 1;
_PROGRESS_BREAD_IS_CAKE = 2;
hopschefinteract = scr_makenpc_fromasset(findsprite(spr_dw_hopschef_idle, "NPCs"));
hopschefinteract.markerstick = false;

with (hopschefinteract)
	scr_plat_make_pauseable();

hopschef = hopschefinteract.marker;
hopschef.sad = false;
table = scr_marker_fromasset(findsprite(spr_dw_garden_hopschef_table, "NPCs"), undefined, 1);
table.image_speed = 0;
table.shadow = scr_marker_frominstance(table);
table.shadow.image_index = 1;
table.shadow.depth = layer_get_depth("TILES_GRASS") - 1000;
bread = scr_makenpc_fromasset(findsprite(spr_dw_garden_hopschef_bread));
bread.marker.depth = table.depth - 1;
bread.marker.image_speed = 0;
bread.smashed = false;
bread.enhanced = false;
bread.cake = false;
bread.siner = 0;
bread.marker.flowermarker = -4;

bread.can_water = function() {
	return bread.marker.flowermarker == -4;
};

bread.draw_watering_reticle = function() {
	with (obj_dw_garden_hopschef.bread.marker) {
		if (!obj_dw_garden_hopschef.bread.cake)
			scr_draw_outline(2, 16776960, 1);
	}
};

platforming_table = instance_create(table.x, table.y, obj_sourdough_table);
platforming_bread = instance_create(bread.x, bread.y - 60, obj_sourdough);

with (platforming_table) {
	scr_darksize();
	scr_platswap_init(self, true);
}

with (platforming_bread)
	scr_darksize();

hopgamecon = 0;
hopgametimer = 0;
hopgame_counter = 0;
hopgame_jumpwindow = 0;
hopgame_jumpedwell = 0;
hopgame_loops = 0;
hopschef_animates = 1;
act_hopping = -4;

with (hopschef) {
	scr_platswap_init(self, true);
	mode = 1;
}

cutscenecon = 0;
platformmode = false;
shocked_timer = 0;
funcInit = 0;
flora_left = -4;
flora_right = -4;
jump_rope = -4;
time_since_jump = 0;
rope_step = false;
won_challenge = false;
bounceflower = -4;
bounceflower_leaves = -4;

make_bounceflower = function(arg0) {
	var gm = scr_genmarker("bounceflower");
	bounceflower = instance_create(gm.x, gm.y, obj_slashpusher);
	var bounceflower_should_disable = scr_flag_get_ext(HOPSCHEF_PROGRESS_FLAG, BREAD_BIT, 2) != _PROGRESS_BREAD_IS_CAKE;

	with (bounceflower) {
		scr_plat_depthcast();
		index = 99;
		angle = 90;
		strength = 10.5;
		orb_x = x;
		orb_y = y;
		stem_ease_x = ease_in_quad;
		stem_ease_y = ease_out_quad;
		scr_delay_var("force_yplat", true, 4);
		scr_delay_var("y_plat", ystart, 4);
		disabled = bounceflower_should_disable;
		disabled_lerp = disabled;
	}

	gm = scr_genmarker("bounceflower_leaves");
	bounceflower_leaves = instance_create(gm.x, gm.y - 10, obj_slashpusher_anchor);

	with (bounceflower_leaves) {
		scr_darksize();
		index = 99;
		scr_plat_depthcast();
	}

	if (arg0) {
		scr_plat_depthcast();
		var xx = bounceflower.x;
		var yy = bounceflower.y;
		bounceflower.x -= 240;
		bounceflower.y += 160;
		scr_lerpvar_instance(bounceflower, "x", bounceflower.x, xx, 30, -1, "out");
		scr_lerpvar_instance(bounceflower, "y", bounceflower.y, yy, 15, -1, "out");
	}
};

hopschef_throw_money = function(arg0) {
	if (arg0[0] > 0)
		scr_plat_makecoins(hopschef.x + 60, hopschef.y + 20, -arg0[0], 60, 25, 12, 4);

	if (arg0[1] > 0)
		scr_plat_makecoins(hopschef.x + 60, hopschef.y + 20, arg0[1], 60, 25, 12, 4);
};

last_bread_time = 0;

bread_sequence_end = function() {
	global.interact = 1;

	with (obj_plat_bread_manager)
		other.last_bread_time = timeleft;

	var best_time = global.flag[SCORE_FLAG];

	if (last_bread_time < best_time || best_time == 0) {
		var flag = scr_flag_get_ext(HOPSCHEF_PROGRESS_FLAG, BREAD_BIT, 2);

		if (flag < _PROGRESS_BREAD_IS_CAKE)
			last_bread_time = 600 - last_bread_time;

		global.flag[SCORE_FLAG] = last_bread_time;
	}

	snd_free(global.currentsong[0]);
	snd_play(snd_lancerwhistle);
	cutscenecon = 5.5;
};

bread_watered = false;
bread.watered = false;

water_bread = function() {
	bread_watered = true;

	with (bread) {
		if (cake) {
			watered++;

			if ((watered % 4) == 1) {
				var side = -1;

				with (obj_mainchara) {
					if (x > other.x)
						side = 1;
				}

				snd_play(snd_metal_hit_strong, 0.6, 2);
				var xx = mean(bbox_left, bbox_right) + (random_range(40, 60) * side);
				var yy = y + random_range(60, 100);
				var dmg = instance_create(xx, yy, obj_dmgwriter);
				dmg.damage = 0;
				dmg.showzeroes = 1;
				dmg.noextend = 1;
				scr_make_ripple(xx, yy, 4, 16777215, 30, 30, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);
			}
		} else if (!watered) {
			watered = true;

			with (marker) {
				flowermarker = instance_create(mean(bbox_left, bbox_right) - 20, y - 12, obj_marker);

				with (flowermarker) {
					sprite_index = spr_ralsei_flower_only;
					scr_darksize();
					depth = other.depth - 1;
					image_speed = 0;
					scr_lerpvar("image_index", 0, 6, 12);
					snd_play(snd_harp_strum, 1, 1.1);
				}
			}
		}
	}
};
