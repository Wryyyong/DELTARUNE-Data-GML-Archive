function scr_set_facing_sprites(arg0) {
	_actorname = arg0;
	name = arg0;

	if (is_string(_actorname)) {
		if (_actorname == "kris") {
			name = "kris";

			if (global.darkzone == 0)
				_actorname = "krislight";

			if (global.darkzone == 1)
				_actorname = "krisdark";
		}

		if (_actorname == "susie") {
			name = "susie";

			if (global.darkzone == 0) {
				_actorname = "susielight";

				if (global.chapter >= 2)
					_actorname = "susielighteyes";
			}

			if (global.darkzone == 1) {
				if (global.chapter == 1)
					_actorname = "susiedark";

				if (global.chapter >= 2)
					_actorname = "susiedarkeyes";
			}
		}

		if (_actorname == "ralsei") {
			name = "ralsei";

			if (global.chapter <= 1)
				_actorname = "ralseihat";

			if (global.chapter > 1)
				_actorname = "ralseinohat";

			if (global.chapter == 5) {
				if (scr_flag_get(1311) == 1)
					_actorname = "ralseihat";
			}
		}

		if (_actorname == "noelle") {
			name = "noelle";

			if (global.darkzone == 0)
				_actorname = "noellelight";

			if (global.darkzone == 1)
				_actorname = "noelledark";
		}

		if (_actorname == "berdly") {
			name = "berdly";

			if (global.darkzone == 0)
				_actorname = "berdlylight";
		}

		if (_actorname == "krislight") {
			usprite = spr_krisu;
			rsprite = spr_krisr;
			dsprite = spr_krisd;
			lsprite = spr_krisl;
		}

		if (_actorname == "krislight_balloon") {
			usprite = spr_krisu_walk_balloon;
			rsprite = spr_krisr_walk_balloon;
			dsprite = spr_krisd_walk_balloon;
			lsprite = spr_krisl_walk_balloon;
		}

		if (_actorname == "krisdark") {
			usprite = spr_krisu_dark;
			rsprite = spr_krisr_dark;
			dsprite = spr_krisd_dark;
			lsprite = spr_krisl_dark;
		}

		if (_actorname == "susielight") {
			usprite = spr_susieu;
			rsprite = spr_susier;
			dsprite = spr_susied;
			lsprite = spr_susiel;
		}

		if (_actorname == "susielighteyes") {
			usprite = spr_susie_walk_up_lw;
			rsprite = spr_susie_walk_right_lw;
			dsprite = spr_susie_walk_down_lw;
			lsprite = spr_susie_walk_left_lw;
		}

		if (_actorname == "susiedark") {
			usprite = spr_susieu_dark;
			rsprite = spr_susier_dark;
			dsprite = spr_susied_dark;
			lsprite = spr_susiel_dark;
			specialsprite[4] = spr_susie_shock_r;
			specialsprite[5] = spr_susie_shock;
		}

		if (_actorname == "susiedarkeyes") {
			usprite = spr_susie_walk_up_dw;
			rsprite = spr_susie_walk_right_dw;
			dsprite = spr_susie_walk_down_dw;
			lsprite = spr_susie_walk_left_dw;
			specialsprite[4] = spr_susie_shock_r;
			specialsprite[5] = spr_susie_shock;
		}

		if (_actorname == "susieunhappy") {
			name = "susie";

			if (global.darkzone == 1) {
				usprite = spr_susie_walk_up_dw;
				rsprite = spr_susie_walk_right_dw_unhappy;
				dsprite = spr_susie_walk_down_dw_unhappy;
				lsprite = spr_susie_walk_left_dw_unhappy;
			} else {
				usprite = spr_susie_walk_up_lw;
				rsprite = spr_susie_walk_right_lw_unhappy;
				dsprite = spr_susie_walk_down_lw_unhappy;
				lsprite = spr_susie_walk_left_lw_unhappy;
			}

			specialsprite[4] = spr_susie_shock_r;
			specialsprite[5] = spr_susie_shock;
		}

		if (_actorname == "noellelight") {
			usprite = spr_noelle_walk_up_lw;
			rsprite = spr_noelle_walk_right_lw;
			dsprite = spr_noelle_walk_down_lw;
			lsprite = spr_noelle_walk_left_lw;
		}

		if (_actorname == "noelleunhappy") {
			usprite = spr_noelle_walk_up_lw;
			rsprite = spr_noelle_walk_right_lw_neutral;
			dsprite = spr_noelle_walk_down_lw_neutral;
			lsprite = spr_noelle_walk_left_lw_neutral;
		}

		if (_actorname == "noelledark") {
			usprite = spr_noelle_walk_up_dw;
			lsprite = spr_noelle_walk_left_dw;
			rsprite = spr_noelle_walk_right_dw;
			dsprite = spr_noelle_walk_down_dw;
		}

		if (_actorname == "berdlylight") {
			usprite = spr_berdly_walk_up_lw;
			rsprite = spr_berdly_walk_right_lw;
			dsprite = spr_berdly_walk_down_lw;
			lsprite = spr_berdly_walk_left_lw;

			if (global.flag[457] == 0) {
				usprite = spr_berdly_walk_up_sling;
				rsprite = spr_berdly_walk_right_sling;
				dsprite = spr_berdly_walk_down_sling;
				lsprite = spr_berdly_walk_left_sling;
			}
		}

		if (_actorname == "ralseihat") {
			name = "ralsei";
			usprite = spr_ralseiu;
			rsprite = spr_ralseir;
			dsprite = spr_ralseid;
			lsprite = spr_ralseil;
			specialsprite[5] = spr_ralsei_shock_overworld;
		}

		if (_actorname == "ralseinohat") {
			name = "ralsei";
			usprite = spr_ralsei_walk_up;
			rsprite = spr_ralsei_walk_right;
			dsprite = spr_ralsei_walk_down;
			lsprite = spr_ralsei_walk_left;
		}

		if (_actorname == "ralseiunhappy") {
			name = "ralsei";
			usprite = spr_ralsei_walk_up;
			rsprite = spr_ralsei_walk_right_unhappy;
			dsprite = spr_ralsei_walk_down_unhappy;
			lsprite = spr_ralsei_walk_left_unhappy;
		}

		if (_actorname == "lancer") {
			name = "lancer";
			usprite = spr_lancer_ut;
			rsprite = spr_lancer_rt;
			dsprite = spr_lancer_dt;
			lsprite = spr_lancer_lt;
		}

		if (_actorname == "toriel") {
			name = "toriel";
			usprite = spr_toriel_u;
			rsprite = spr_toriel_r;
			dsprite = spr_toriel_d;
			lsprite = spr_toriel_l;
		}

		if (_actorname == "alphys") {
			name = "alphys";
			usprite = spr_alphysu;
			rsprite = spr_alphysr;
			dsprite = spr_alphysd;
			lsprite = spr_alphysl;
		}

		if (_actorname == "car") {
			usprite = spr_torcar_u;
			dsprite = spr_torcar_d;
			lsprite = spr_torcar_l;
			rsprite = spr_torcar_r;
		}

		if (_actorname == "queen") {
			name = "queen";
			usprite = spr_queen_walk_up;
			dsprite = spr_queen_walk_down;
			lsprite = spr_queen_walk_left;
			rsprite = spr_queen_walk_right;
		}

		if (_actorname == "yellow") {
			name = "yellow";
			usprite = spr_yellow_walk_up;
			dsprite = spr_yellow_walk_down;
			lsprite = spr_yellow_walk_left;
			rsprite = spr_yellow_walk_right;
		}

		if (_actorname == "yellowsad") {
			name = "yellow";
			usprite = spr_yellow_sad_walk_up;
			dsprite = spr_yellow_sad_walk_down;
			lsprite = spr_yellow_sad_walk_left;
			rsprite = spr_yellow_sad_walk_right;
		}

		if (_actorname == "orange") {
			name = "orange";
			usprite = spr_enemy_orange_walk_up;
			dsprite = spr_enemy_orange_walk_down;
			lsprite = spr_enemy_orange_walk_left;
			rsprite = spr_enemy_orange_walk_right;
		}

		if (_actorname == "pink") {
			name = "pink";
			usprite = spr_pink_walk_up;
			dsprite = spr_pink_walk_down;
			lsprite = spr_pink_walk_left;
			rsprite = spr_pink_walk_right;
		}

		if (_actorname == "queenchair") {
			name = "queen";
			usprite = spr_queen_chair_swish_wine;
			dsprite = spr_queen_chair_swish_wine;
			lsprite = spr_queen_chair_swish_wine;
			rsprite = spr_queen_chair_swish_wine;
			specialsprite[4] = spr_queen_chair_ohoho_2;
			specialsprite[5] = spr_queen_chair_ohoho_1;
		}

		if (_actorname == "asgore") {
			name = "asgore";
			usprite = spr_asgoreu;
			dsprite = spr_asgored;
			lsprite = spr_asgorel;
			rsprite = spr_asgorer;
		}

		if (_actorname == "asgoredw") {
			name = "asgore";
			usprite = spr_asgore_walk_up_dw;
			dsprite = spr_asgore_walk_down_dw;
			lsprite = spr_asgore_walk_left_dw;
			rsprite = spr_asgore_walk_right_dw;
		}

		if (_actorname == "asgorearmour") {
			name = "asgore";
			usprite = spr_asgore_armor_walk_up;
			dsprite = spr_asgore_armor_walk_down;
			lsprite = spr_asgore_armor_walk_left;
			rsprite = spr_asgore_armor_walk_right;
		}

		if (_actorname == "sans") {
			name = "sans";
			usprite = spr_sans_u;
			dsprite = spr_sans_d;
			lsprite = spr_sans_l;
			rsprite = spr_sans_r;
		}

		if (_actorname == "flowery" || _actorname == "flowery_right") {
			name = "flowery";
			usprite = spr_flowery_walk_upright;
			dsprite = spr_flowery_walk_downright;
			rsprite = spr_flowery_walk_downright;
			lsprite = spr_flowery_walk_downleft;
		}

		if (_actorname == "flowery_left") {
			name = "flowery";
			usprite = spr_flowery_walk_upleft;
			dsprite = spr_flowery_walk_downleft;
			rsprite = spr_flowery_walk_downright;
			lsprite = spr_flowery_walk_downleft;
		}

		if (_actorname == "flowery_jacket" || _actorname == "flowery_jacketright") {
			name = "flowery";
			usprite = spr_flowery_walk_upright_jacket;
			dsprite = spr_flowery_walk_downright_jacket;
			rsprite = spr_flowery_walk_downright_jacket;
			lsprite = spr_flowery_walk_downleft_jacket;
		}

		if (_actorname == "flowery_jacketleft") {
			name = "flowery";
			usprite = spr_flowery_walk_upleft_jacket;
			dsprite = spr_flowery_walk_downleft_jacket;
			rsprite = spr_flowery_walk_downright_jacket;
			lsprite = spr_flowery_walk_downleft_jacket;
		}
	} else {
		usprite = _actorname;
		dsprite = _actorname;
		rsprite = _actorname;
		lsprite = _actorname;
		sprite_index = _actorname;
	}

	specialsprite[0] = dsprite;
	specialsprite[1] = rsprite;
	specialsprite[2] = usprite;
	specialsprite[3] = lsprite;
	dtsprite = dsprite;
	rtsprite = rsprite;
	utsprite = usprite;
	ltsprite = lsprite;
}
