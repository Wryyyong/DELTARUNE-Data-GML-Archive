if (image_alpha == 0)
	exit;

facechange -= 1;

if (nowface != global.fc)
	facechange = 3;

if (facechange <= 0) {
	if (global.fc == 1) {
		if (global.flag[29] == 0 && global.chapter <= 1) {
			face = spr_face_s0;

			if (global.fe == 1)
				face = spr_face_s1;

			if (global.fe == 2)
				face = spr_face_s2;

			if (global.fe == 3)
				face = spr_face_s3;

			if (global.fe == 4)
				face = spr_face_s4;

			if (global.fe == 5)
				face = spr_face_s5;

			if (global.fe == 6)
				face = spr_face_s6;

			if (global.fe == 7)
				face = spr_face_s7;

			if (global.fe == 8)
				face = spr_face_s8;

			if (global.fe == 9)
				face = spr_face_s9;

			if (global.fe == 10)
				face = spr_face_sA;

			if (global.fe == 11)
				face = spr_face_sB;

			if (global.fe == 12)
				face = spr_face_sC;

			if (global.fe == 13)
				face = spr_face_sD;

			draw_sprite_ext(face, face_index, x - 5, y, f, f, 0, c_white, 1);
		}

		if (global.flag[29] != 0 || global.chapter > 1) {
			face = spr_face_susie_alt;
			face_index = global.fe;

			if (global.fe == 61) {
				face = spr_face_placeholder;
				face_index = 0;
			}

			if (global.chapter == 5) {
				if (global.fe == 9999) {
					face = spr_face_single_susie_alt_ribboninhair;
					face_index = 0;

					if (sprite_exists(facecustom)) {
						face = facecustom;
						face_index = facecustomindex;
					}
				}

				if (global.fe == 9998) {
					face = spr_face_single_susie_alt_lips;
					face_index = 0;
				}

				if (global.fe == 9997) {
					face = spr_face_single_susie_alt_bushes;

					if (global.lang == "ja")
						face = spr_face_single_susie_alt_bushes_ja;

					face_index = 0;
				}
			}

			draw_sprite_ext(face, face_index, x - 5, y, f, f, 0, c_white, 1);

			if (global.chapter == 5) {
				var ribbons = false;
				var spikeyribbons = false;

				with (obj_dw_garden_susiechase)
					spikeyribbons = susieribbons;

				with (obj_dw_garden_ribbonchest)
					ribbons = susieribbons;

				if (ribbons)
					draw_sprite_ext(spr_face_susie_ribbonoverlay, 0, x - 29, y - 24, 2, 2, 0, c_white, 1);

				if (spikeyribbons)
					draw_sprite_ext(spr_face_susie_spikeribbonoverlay, 0, x - 29, y - 24, 2, 2, 0, c_white, 1);
			}
		}
	}

	if (global.fc == 2) {
		face = spr_face_r_dark;

		if (global.flag[30] == 1)
			face = spr_face_r_hood;

		if (global.flag[30] == 2 || global.chapter > 1)
			face = spr_face_r_nohat;

		if (global.chapter == 5) {
			if (scr_flag_get(1311) == 1)
				face = spr_face_r_dark;
		}

		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		if (global.fe == 99999) {
			face = spr_face_r_nohat_additional;
			face_index = 4;
		}

		draw_sprite_ext(face, face_index, x - 15, y - 10, f, f, 0, c_white, 1);
	}

	if (global.fc == 3) {
		face = spr_face_n0;

		if (global.fe == 1)
			face = spr_face_n1;

		if (global.fe == 2)
			face = spr_face_n2;

		if (global.fe == 3)
			face = spr_face_n3;

		if (global.fe == 4)
			face = spr_face_n4;

		if (global.fe == 5)
			face = spr_face_n5;

		if (global.fe == 6)
			face = spr_face_n6;

		if (global.fe == 7)
			face = spr_face_n7;

		if (global.fe == 8)
			face = spr_face_n8;

		if (global.fe == 9)
			face = spr_face_n9;

		if (global.chapter >= 2) {
			face = spr_face_n_matome;

			if (global.tempflag[63] == 1)
				face = spr_face_n_matome_extended;

			face_index = global.fe;
		}

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		var shakey = scr_flag_get(1420) == 1;

		if (shakey) {
			timer++;
			var base_x = x - 12;
			var base_y = y - 10;

			if ((timer % 2) == 1) {
				offset_x = choose(-1, 0, 1);
				offset_y = choose(-1, 0, 1);
			}

			draw_sprite_ext(face, face_index, base_x + offset_x, base_y + offset_y, f, f, 0, c_white, 1);
		} else {
			draw_sprite_ext(face, face_index, x - 12, y - 10, f, f, 0, c_white, 1);
		}
	}

	if (global.fc == 4) {
		draw_sprite_ext(spr_face_tbody, 0, x - 7, y + 29, f, f, 0, c_white, 1);
		face = spr_face_t0;

		if (global.fe == 1)
			face = spr_face_t1;

		if (global.fe == 2)
			face = spr_face_t2;

		if (global.fe == 3)
			face = spr_face_t3;

		if (global.fe == 4)
			face = spr_face_t4;

		if (global.fe == 5)
			face = spr_face_t5;

		if (global.fe == 6)
			face = spr_face_t6;

		if (global.fe == 7)
			face = spr_face_t7;

		if (global.fe == 8)
			face = spr_face_t8;

		if (global.fe == 9)
			face = spr_face_t9;

		if (global.fe >= 9) {
			face = spr_face_toriel_matome_extended;
			face_index = global.fe;
		}

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x, y, f, f, 0, c_white, 1);
	}

	if (global.fc == 5) {
		face = spr_face_l0;
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 15, y - 10, f, f, 0, c_white, 1);
	}

	if (global.fc == 6) {
		face = spr_face_sans0;

		if (global.fe == 1)
			face = spr_face_sans1;

		if (global.fe == 2)
			face = spr_face_sans2;

		if (global.fe == 3)
			face = spr_face_sans3;

		if (global.fe == 4)
			face = spr_face_sans4;

		if (global.fe == 5)
			face = spr_face_sans5;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x, y, f, f, 0, c_white, 1);
	}

	if (global.fc == 9) {
		face = spr_face_undyne;
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 10, y, f, f, 0, c_white, 1);
	}

	if (global.fc == 10) {
		face = spr_face_asgore0;

		if (global.fe == 1)
			face = spr_face_asgore1;

		if (global.fe == 2)
			face = spr_face_asgore2;

		if (global.fe == 3)
			face = spr_face_asgore3;

		if (global.fe == 4)
			face = spr_face_asgore4;

		if (global.fe == 5)
			face = spr_face_asgore5;

		if (global.fe == 6)
			face = spr_face_asgore6;

		if (global.fe == 7)
			face = spr_face_asgore7;

		if (global.fe == 8)
			face = spr_face_asgore8;

		var crown_mode = global.darkzone == 1;

		if (crown_mode)
			face = asset_get_index("spr_face_asgore" + string(global.fe) + "_crown");

		if (global.fe >= 9) {
			face = crown_mode ? 2509 : 5780;
			face_index = global.fe;
		}

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 10, y, f, f, 0, c_white, 1);
	}

	if (global.fc == 11) {
		face = spr_alphysface;
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 10, y, f, f, 0, c_white, 1);
	}

	if (global.fc == 12) {
		face = spr_face_b0;

		if (global.fe == 1)
			face = spr_face_b1;

		if (global.fe == 2)
			face = spr_face_b2;

		if (global.fe == 3)
			face = spr_face_b3;

		if (global.fe == 4)
			face = spr_face_b4;

		if (global.fe == 5)
			face = spr_face_b5;

		if (global.fe == 6)
			face = spr_face_b1;

		if (global.fe == 7)
			face = spr_face_b1;

		if (global.fe == 8)
			face = spr_face_b1;

		if (global.fe == 9)
			face = spr_face_b1;

		if (global.darkzone == 1) {
			face = spr_face_berdly_dark;
			face_index = global.fe;
		} else {
			face = spr_face_berdly;
			face_index = global.fe;
		}

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 10, y, f, f, 0, c_white, 1);
	}

	if (global.fc == 13) {
		face = spr_face_catti;
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 10, y, f, f, 0, c_white, 1);
	}

	if (global.fc == 14) {
		face = spr_face_jock0;

		if (global.fe == 1)
			face = spr_face_jock1;

		if (global.fe == 1)
			face = spr_face_jock2;

		if (global.fe == 1)
			face = spr_face_jock3;

		if (global.fe == 1)
			face = spr_face_jock4;

		if (global.fe == 1)
			face = spr_face_jock5;

		if (global.fe == 1)
			face = spr_face_jock6;

		if (global.fe == 1)
			face = spr_face_jock7;

		if (global.fe == 1)
			face = spr_face_jock8;

		if (global.fe == 1)
			face = spr_face_jock9;

		if (global.flag[1336] >= 2)
			face = spr_face_jock_beard;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 10, y, f, f, 0, c_white, 1);
	}

	if (global.fc == 15) {
		face = spr_face_rudy;
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 12, y - 10, f, f, 0, c_white, 1);
	}

	if (global.fc == 16) {
		face = spr_face_catty;
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 10, y, f, f, 0, c_white, 1);
		var hands_active = global.fe == 11;

		if (hands_active) {
			timer++;
			anim += 0.1;
			var base_x = x - 10;
			var hand_x = base_x + offset;

			if ((timer % 2) == 1)
				offset = choose(-1, 0, 1);

			draw_sprite_ext(spr_face_catty_alt, anim, x - 10, y, f, f, 0, c_white, 1);
			draw_sprite_ext(spr_face_catty_hand_left, 0, hand_x, y, f, f, 0, c_white, 1);
			draw_sprite_ext(spr_face_catty_hand_right, 0, hand_x, y, f, f, 0, c_white, 1);
		}
	}

	if (global.fc == 17) {
		face = spr_face_bratty;
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 5, y + 2, f, f, 0, c_white, 1);
	}

	if (global.fc == 18) {
		face = spr_face_rurus;
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 10, y, f, f, 0, c_white, 1);

		if (global.flag[326] == 1)
			draw_sprite_ext(spr_face_rurus_piratehat, face_index, x - 10 - (3 * f), y - (4 * f), f, f, 0, c_white, 1);
	}

	if (global.fc == 19) {
		face = spr_face_burgerpants;
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 5, y - 5, f, f, 0, c_white, 1);
	}

	if (global.fc == 20) {
		face = spr_face_king;
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 5, y - 5, f, f, 0, c_white, 1);
	}

	if (global.fc == 21) {
		face = scr_84_get_sprite("spr_face_queen");
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x, y, f, f, 0, c_white, 1);
	}

	if (global.fc == 22) {
		face = spr_face_carol;
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x - 9, y - 4, f, f, 0, c_white, 1);
	}

	if (global.fc == 23) {
		face = spr_face_flowery;
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x + 8, y, f, f, 0, c_white, 1);
	}

	if (global.fc == 24) {
		face = spr_face_flowery_d;
		face_index = global.fe;

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
		}

		draw_sprite_ext(face, face_index, x + 1, y + 6, f, f, 0, c_white, 1);
	}

	if (global.fc == 25) {
		face = spr_face_blue;
		var __xoff = 0;
		var __yoff = 0;
		var scale = f;
		var imgindex = global.fe;

		if (global.fe == 58) {
			scale = 1;
			face = spr_face_blue_butterfly_angy;
			siner++;
			__xoff = -58;
			__yoff = -5;
			imgindex = siner * 0.4166666666666667;

			if (facecustom != -4) {
				if (facecustom == "blush") {
					face = spr_face_blue_butterfly_blush;
					imgindex = siner * 0.4166666666666667;
				}
			}
		}

		if (global.fe == 59)
			face = spr_face_blank;

		if (global.fe == 60) {
			scale = 1;
			face = spr_face_blue_butterfly;
			siner++;
			__xoff = -58;
			__yoff = -5;
			imgindex = (sin(siner / 9) * 3.5) + 3.5;
		}

		if (global.fe == 61) {
			face = spr_face_placeholder;
			face_index = 0;
			timer = 0;
		}

		draw_sprite_ext(face, imgindex, (x - 12) + __xoff, (y - 1) + __yoff, scale, scale, 0, c_white, 1);
	}
}

nowface = global.fc;
