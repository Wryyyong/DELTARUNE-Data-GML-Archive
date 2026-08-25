scr_musicer("minigame_kart.ogg");
con = 0;
timer = 0;
init = 0;
siner = 0;
roomphase = 0;
turnofflayers("CUT");
turnofflayers("DEBUG");
turnofflayers("NPCs");
lancer = -4;
queen = -4;
sadqueen = -4;
rouxls = scr_makenpc_fromasset(findsprite(spr_dw_ralsei_castle_basketball_boxClosed), true);

with (rouxls) {
	with (marker) {
		con = 0;
		timer = 0;
		siner = 0;
		rouxls = scr_marker_fromasset(findsprite(spr_rurus_idle_half));
		bg = scr_marker_fromasset(findsprite(spr_dw_ralsei_castle_basketball_boxOpened_top));
		fg = scr_marker_fromasset(findsprite(spr_dw_ralsei_castle_basketball_boxOpened_bottom));
		rouxls.depth = depth;
		rouxls.image_speed = 0;
		bg.depth = rouxls.depth + 5;
		fg.depth = rouxls.depth - 5;
		fg.visible = 0;
		bg.visible = 0;
		rouxls.visible = 0;

		close = function() {
			var movetime = 6;

			with (rouxls) {
				scr_lerpvar("y", y, y + 50, movetime, 1, "in");
				scr_lerpvar("image_yscale", 2, 1.2, movetime, 1, "in");
			}

			delay_function(function() {
				image_alpha = 1;
				rouxls.visible = false;
				bg.visible = false;
				fg.visible = false;
				snd_play(snd_locker);
			}, movetime);
		};

		open = function() {
			with (instance_create(x + 51, y + 12, obj_dw_ralsei_castle_basketball_ball)) {
				depth = other.rouxls.depth + 1;
				scr_size(2, 2);
			}

			image_alpha = 0;
			bg.visible = true;
			fg.visible = true;
			snd_play(snd_locker);

			with (rouxls) {
				visible = true;
				image_yscale = 1.1;
				setxy(xstart, ystart + 56);
				scr_lerpvar("y", y, ystart, 16, -2, "out");
				scr_lerpvar("image_yscale", image_yscale, 2, 4, -1, "out");
			}
		};

		step_func = function() {
		};
	}
}

var queensad = false;

if (scr_flag_get(388) == 1)
	queensad = true;

lancer = scr_makenpc_fromasset(findsprite(spr_lancer_floor_spin, "NPCs"), true);
lancer.markerstick = false;

if (queensad)
	lancer.x -= 180;

with (lancer.marker) {
	if (queensad)
		x -= 180;

	timer = 0;
	con = 0;
	bounce = 1;
	bouncethresh = 40;
	gravity = 1.5;
	image_speed = 0.5;

	step_func = function() {
		timer++;

		if (timer >= bouncethresh) {
			timer = 0;
			bounce = 1;
			bouncethresh = irandom_range(45, 50);
		}
	};

	end_step_func = function() {
		if (y > ystart) {
			y = ystart;
			vspeed = -vspeed * 0.8;

			if (bounce == 1) {
				bounce = 0;
				vspeed = -12;
			}
		}
	};

	draw_func = function() {
		draw_self_even();
	};
}

if (!queensad) {
	queen = scr_makenpc_fromasset(findsprite(spr_queen_right, "NPCs"), true);
} else {
	sadqueen = scr_makenpc_fromasset(findsprite(spr_queen_down_stickbasket, "NPCs"), true);

	with (sadqueen) {
		pokecon = 0;
		timer = 0;
		thresh = 0;
	}
}

with (queen)
	marker.sprite_index = spr_queen_shimmying;

if (!queensad) {
	hoop1 = scr_marker_fromasset(findsprite(spr_dw_ralsei_castle_basketball_hoop, undefined, #FF9999), undefined, 1);

	with (hoop1)
		image_blend = c_white;
}

hoop2 = scr_marker_fromasset(findsprite(spr_dw_ralsei_castle_basketball_hoop, undefined, #FFFF87), undefined, 1);

with (hoop2)
	image_blend = c_white;

var maketenna = scr_tenna_in_castletown();
jumbotron = -4;
tenna = -4;
addison1 = -4;
addison2 = -4;

if (maketenna) {
	var tloc = findspriteinfo(spr_tenna_battle_full, "NPCs");
	tenna = instance_create(tloc.x, tloc.y, obj_actor_tenna);

	with (tenna) {
		scr_delay_var("drawtype", 2, 2);
		auto_depth = false;
		scr_depth_alt();
		int = scr_makenpc_fromasset(findsprite(spr_solidblock_color, "NPCs", #FF9999));
		int.marker.visible = false;
		int.tenna = id;
	}

	addison1 = scr_makenpc_fromasset(findsprite(spr_npc_addison_pipsi, "NPCs"));
	addison2 = scr_makenpc_fromasset(findsprite(spr_npc_addison_bighead, "NPCs"));
	var jumbospot = findspriteinfo(spr_dw_ralsei_castle_basketball_jumbo, "CUT_TennaCutscene");
	jumbotron = instance_create(jumbospot.x, jumbospot.y, obj_object);

	with (jumbotron) {
		depth = 10000;
		crttimer = 0;
		crt_glitch = 0;
		chromStrength = 0.25;
		screenwidth = 86;
		screenheight = 74;
		draw = "none";
		animindex = 0;
		change = -1;
		staticsnd = -4;
		dancespeed = 1;
		danceindex = 0;
		surf = -4;
		sprite_index = spr_dw_ralsei_castle_basketball_jumbo;
		image_xscale = 2;
		image_yscale = 2;

		clean_step = function() {
			if (surface_exists(surf))
				surface_free(surf);
		};

		dochange = function(arg0 = 6) {
			change = arg0;
			snd_stop(staticsnd);
			staticsnd = snd_play(snd_tv_static);
			delay_function(function() {
				snd_stop(staticsnd);
			}, arg0);
		};

		draw_func = function() {
			animindex++;
			danceindex += dancespeed;

			if (!surface_exists(surf)) {
				change--;
				surf = surface_create(screenwidth, screenheight);
				surface_set_target(surf);
				crttimer = (crttimer + 0.5) % 3;
				var _vig = crt_glitch ? (0.2 + random(clamp(crt_glitch / 200, 0, 0.1))) : 0;
				var _vigint = power(1.5, 1.5 - _vig) * 18;
				var _chrom_scale = crt_glitch ? (irandom_range(-4, 4) * clamp(crt_glitch / 5, 1, 5)) : chromStrength;

				if (_chrom_scale == 0)
					_chrom_scale = 1;

				var _filteramount = 0.1 + min(crt_glitch / 100, 0.1);

				if (!change) {
					if (draw == "pushing")
						_chrom_scale = 0;
				}

				shader_replace_simple_set_hook(5);
				shader_set_uniform_f(shader_get_uniform(shd_crt, "texel"), 0.0005208333333333333, 0.000925925925925926);
				shader_set_uniform_f(shader_get_uniform(shd_crt, "vignette_scale"), _vig);
				shader_set_uniform_f(shader_get_uniform(shd_crt, "vignette_intensity"), _vigint);
				shader_set_uniform_f(shader_get_uniform(shd_crt, "chromatic_scale"), _chrom_scale);
				shader_set_uniform_f(shader_get_uniform(shd_crt, "filter_amount"), _filteramount);
				shader_set_uniform_f(shader_get_uniform(shd_crt, "time"), crttimer);

				for (var i = 0; i < 4; i++) {
					var xloc = -((animindex % 80) - (80 * i));
					var yloc = -((animindex % 80) - (80 * i));
					draw_sprite_ext(spr_dw_tv_starbgtile, animindex * 0.5, xloc, yloc, 1, 1, 0, c_white, 1);
					draw_sprite_ext(spr_dw_tv_starbgtile, animindex * 0.5, xloc + 80, yloc, 1, 1, 0, c_white, 1);
					draw_sprite_ext(spr_dw_tv_starbgtile, animindex * 0.5, xloc - 80, yloc, 1, 1, 0, c_white, 1);
				}

				if (draw == "tenna") {
					var tx = 28;
					var ty = 2;
					var xloop = screenwidth / 64;
					draw_sprite(bg_building_townhall, 0, -40, -90);
					draw_sprite_ext(spr_rainbow, 0, animindex % screenwidth, -3, xloop, 1, 0, c_white, 1);
					draw_sprite_ext(spr_rainbow, 0, (animindex % screenwidth) - screenwidth, -3, xloop, 1, 0, c_white, 1);
					draw_sprite_ext(spr_tenna_dance_cabbage_smol, danceindex, tx, ty, 1, 1, 0, c_white, 1);
				}

				if (draw == "pushing") {
					draw_sprite_ext(spr_dw_ranking_doors, 0, -40, -12, 2, 2, 0, c_white, 1);
					var pushing = 8039;

					if (global.lang == "ja")
						pushing = 2811;

					draw_sprite(pushing, 0, 14, -20 + (sin(animindex / 12) * 3));
					draw_sprite_ext(spr_krisd_dark, 0, 4, 32, 2, 2, 0, c_white, 1);
					draw_sprite_ext(spr_ralsei_walk_down_blush, 0, 40, 20, 2, 2, 0, c_white, 1);
				}

				if (draw == "q") {
					var memfont = draw_get_font();
					draw_set_font(fnt_mainbig);
					var res = {
						h: draw_get_halign(),
						v: draw_get_valign()
					};
					draw_set_halign(fa_center);
					draw_set_valign(fa_middle);
					var _x = screenwidth / 2;
					var _y = ((screenheight / 2) - 8) + (sin(animindex / 4) * 4);
					draw_set_color(#06112D);

					for (var i = 1; i < 4; i++) {
						ang = animindex * 4;
						draw_text_transformed(_x + i, _y + i, "?", 2, 2, ang);
					}

					draw_set_color(c_white);
					var ang = animindex * 4;
					draw_text_transformed(_x, _y, "?", 2, 2, ang);
					draw_set_font(memfont);
					draw_set_halign(res.h);
					draw_set_valign(res.v);
				}

				if (change > 0) {
					var xloc = -40 + random(20);
					var yloc = -40 + random(20);

					for (var i = 0; i < 7; i++) {
						for (var j = 0; j < 6; j++)
							draw_sprite(spr_staticloop, 0, xloc + (i * 20) + (random(4) * choose(-1, 1)), yloc + (j * 20) + (random(4) * choose(-1, 1)));
					}
				}

				shader_replace_simple_reset_hook();
				surface_reset_target();
			}

			draw_surface_ext(surf, x + 46, y + 10, 2, 2, 0, c_white, 1);
			var pos = {
				x1: x + 6,
				y1: y + 36,
				x2: x + 24,
				y2: y + 22,
				x3: x + 24,
				y3: y + 144,
				x4: x + 6,
				y4: y + 126
			};
			draw_sprite_pos_fixed_col(6488, 0, pos.x1, pos.y1, pos.x2, pos.y2, pos.x3, pos.y3, pos.x4, pos.y4, 8149829, 1);
			draw_surface_pos_fixed(surf, 0, pos.x1, pos.y1, pos.x2, pos.y2, pos.x3, pos.y3, pos.x4, pos.y4, 0.5);
			pos = {
				x1: x + 238,
				y1: y + 22,
				x2: x + 256,
				y2: y + 36,
				x3: x + 256,
				y3: y + 126,
				x4: x + 238,
				y4: y + 146
			};
			draw_sprite_pos_fixed_col(6488, 0, pos.x1, pos.y1, pos.x2, pos.y2, pos.x3, pos.y3, pos.x4, pos.y4, 8149829, 1);
			draw_surface_pos_fixed(surf, 0, pos.x1, pos.y1, pos.x2, pos.y2, pos.x3, pos.y3, pos.x4, pos.y4, 0.5);
			draw_sprite_ext(spr_dw_ralsei_castle_basketball_jumbo, 0, x, y, 2, 2, 0, c_white, 1);
			surface_free(surf);
		};
	}
}

bitvals = 2;
howmanyvals = 1;
bitflag = 1302;
sawqueencutscene = array_get(scr_bitmask_to_array(global.flag[bitflag], howmanyvals, bitvals), 0);

updateflags = function() {
	var bitarray = [sawqueencutscene];
	global.flag[bitflag] = scr_array_to_bitmask(bitarray, howmanyvals);
	show_debug_message_concat(bitarray);
};
