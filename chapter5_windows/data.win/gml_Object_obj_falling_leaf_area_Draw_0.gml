var lp = leafling_petal;

if (lp == -4)
	lp = weak_leafling_petal;

with (lp) {
	if (drawoffscreen == 0) {
		dodraw = 1;
		tolerance = abs(sprite_height) + abs(sprite_width);

		if (!scr_onscreen_tolerance(id, tolerance))
			dodraw = 0;
	} else {
		dodraw = true;
	}

	if (dodraw && visible) {
		drawx = 0;
		drawsiner += 0.25;
		tempx = x;
		x += drawx;
		superscalex = 0;
		superdrawx = 0;
		superscalexb = 1;

		if (instance_exists(obj_plat_player)) {
			gpu_set_blendmode(bm_add);

			for (i = 0; i < 5; i++) {
				var aura = (i * 9) + ((drawsiner * 3) % 9);
				var aurax = (aura * 0.75) + (sin(aura / 4) * 4);
				var auray = 45 * scr_ease_in(aura / 45, 1);
				var aurayscale = min(80 / sprite_height, 1);
				draw_sprite_ext(sprite_index, image_index, x - ((aurax / 180) * sprite_width), y - ((auray / 82) * sprite_height * aurayscale), image_xscale + (aurax / 36), image_yscale + ((auray / 36) * aurayscale), image_angle, c_red, image_alpha * (1 - (auray / 45)) * 0.5);
			}

			gpu_set_blendmode(bm_normal);
			var xmult = clamp((70 / sprite_width) * 4, 4, 8);
			var ymult = min((80 / sprite_height) * 5, 5);
			var ysmult = min((80 / sprite_height) * 0.2, 0.2);
			draw_sprite_ext_centerscale(sprite_index, image_index, x + superdrawx + (sin(drawsiner / 5) * xmult), y + (cos(drawsiner / 5) * ymult), image_xscale + superscalex, image_yscale + (sin(drawsiner / 5) * ysmult), image_angle, 255, image_alpha * 0.2);
			draw_sprite_ext_centerscale(sprite_index, image_index, (x + superdrawx) - (sin(drawsiner / 5) * xmult), y - (cos(drawsiner / 5) * ymult), image_xscale + superscalex, image_yscale - (sin(drawsiner / 5) * ysmult), image_angle, 255, image_alpha * 0.2);
			scr_draw_outline_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_red, image_alpha * 0.3, 2);
		}

		draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
		x = tempx;
	}
}
