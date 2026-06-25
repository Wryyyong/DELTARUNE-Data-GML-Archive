if (scr_debug()) {
	if (keyboard_check_pressed(ord("R")))
		room_restart();
}

if (scr_debug()) {
	if (keyboard_check_pressed(ord("Z"))) {
		var ideal = [326, 194];

		with (kris) {
			var krisflash = function() {
				var flash = scr_marker_centered_frominstance(id);

				with (flash) {
					fog = 16777215;
					depth = other.depth - 10;
					scr_lerpvar("image_alpha", 1, 0, 8);
					scr_lerpvar("image_xscale", image_xscale, image_xscale * 1.5, 8);
					scr_lerpvar("image_yscale", image_yscale, image_yscale * 1.5, 8);
					scr_doom(id, 15);
				}

				var flash2 = scr_marker_centered_frominstance(id);

				with (flash2) {
					fog = 16777215;
					depth = other.depth - 10;
					scr_lerpvar("image_alpha", 1, 0, 12);
					scr_doom(id, 12);
				}
			};

			var xoff = 24;
			var yoff = 38;
			sprite_index = spr_kris_plat_land;
			x += xoff;
			y += yoff;
			scr_lerpvar("x", x, ideal[0] + xoff, 8, 3, "out");
			scr_lerpvar("y", y, ideal[1] + yoff, 8, 3, "out");
			delay_function(krisflash, 8);

			var runright = function() {
				sprite_index = spr_kris_plat_run;
				image_speed = 1/3;
				hspeed = 12;
				friction = -1;

				with (scr_marker_ext(x, y, spr_vfx_directional_hit, 2, 2)) {
					var count = sprite_get_number(spr_vfx_directional_hit);
					scr_lerpvar("image_index", 0, count, 6);
				}

				for (var i = 0; i < 20; i++) {
					with (scr_marker_ext(x, y, spr_spin_petal, 2, 2)) {
						image_speed = 0.5 - random(0.25);
						image_index = random(5);
						hspeed = -8 - random(16);
						vspeed = random_range(-8, 8);
						friction = 0.5;
						scr_doom(id, 50);
					}
				}
			};

			delay_function(runright, 16);
		}

		with (ralsei) {
			var krisflash = function() {
				var flash = scr_marker_centered_frominstance(id);

				with (flash) {
					fog = 16777215;
					depth = other.depth - 10;
					scr_lerpvar("image_alpha", 1, 0, 8);
					scr_lerpvar("image_xscale", image_xscale, image_xscale * 1.5, 8);
					scr_lerpvar("image_yscale", image_yscale, image_yscale * 1.5, 8);
					scr_doom(id, 15);
				}

				var flash2 = scr_marker_centered_frominstance(id);

				with (flash2) {
					fog = 16777215;
					depth = other.depth - 10;
					scr_lerpvar("image_alpha", 1, 0, 12);
					scr_doom(id, 12);
				}
			};

			var runright = function() {
				sprite_index = spr_plat_ralsei_run_hat;
				image_speed = 1/3;
				hspeed = 12;
				friction = -1;

				with (scr_marker_ext(x, y, spr_vfx_directional_hit, 2, 2)) {
					var count = sprite_get_number(spr_vfx_directional_hit);
					scr_lerpvar("image_index", 0, count, 6);
					image_blend = merge_color(c_lime, c_white, 0.8);
				}
			};

			var xoff = 24;
			var yoff = 30;
			sprite_index = spr_plat_ralsei_land_hat;
			x += xoff;
			y += yoff;
			scr_lerpvar("x", x, (ideal[0] + xoff) - 80, 8, 3, "out");
			scr_lerpvar("y", y, ideal[1] + yoff + 40, 8, 3, "out");
			delay_function(krisflash, 8);
			delay_function(runright, 16);
		}

		with (susie) {
			var krisflash = function() {
				var flash = scr_marker_centered_frominstance(id);

				with (flash) {
					fog = 16777215;
					depth = other.depth - 10;
					scr_lerpvar("image_alpha", 1, 0, 8);
					scr_lerpvar("image_xscale", image_xscale, image_xscale * 1.5, 8);
					scr_lerpvar("image_yscale", image_yscale, image_yscale * 1.5, 8);
					scr_doom(id, 15);
				}

				var flash2 = scr_marker_centered_frominstance(id);

				with (flash2) {
					fog = 16777215;
					depth = other.depth - 10;
					scr_lerpvar("image_alpha", 1, 0, 12);
					scr_doom(id, 12);
				}
			};

			var runright = function() {
				sprite_index = spr_plat_susie_run;
				image_speed = 1/3;
				hspeed = 12;
				friction = -1;

				with (scr_marker_ext(x, y, spr_vfx_directional_hit, 2, 2)) {
					var count = sprite_get_number(spr_vfx_directional_hit);
					scr_lerpvar("image_index", 0, count, 6);
					image_blend = merge_color(c_fuchsia, c_white, 0.8);
				}
			};

			var xoff = 24;
			var yoff = 38;
			sprite_index = spr_plat_susie_land;
			x += xoff;
			y += yoff;
			scr_lerpvar("x", x, ((ideal[0] + xoff) - 80) + 20, 8, 3, "out");
			scr_lerpvar("y", y, (ideal[1] + yoff) - 40, 8, 3, "out");
			delay_function(krisflash, 8);
			delay_function(runright, 16);
		}

		for (var i = 0; i < array_length(tori); i++) {
			with (tori[i]) {
				var doflash = function() {
					var flash = scr_marker_centered_frominstance(id);

					with (flash) {
						fog = 16777215;
						image_blend = c_orange;
						depth = other.depth - 10;
						scr_lerpvar("image_alpha", 1, 0, 16);
						scr_doom(id, 16);
					}
				};

				delay_function(doflash, 8);
			}
		}
	}
}
