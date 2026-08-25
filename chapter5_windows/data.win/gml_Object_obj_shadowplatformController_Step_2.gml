if (instance_exists(obj_dw_fcastle_fusumadodge))
	exit;

var ys = array_get(scr_platswap_yscale(), 0);

if (ys == 1) {
	if (refresh_blocks) {
		var li = ds_list_create();
		refresh_blocks = false;

		with (obj_plat_floor) {
			if (extflag == "shadowplatform" || extflag == "shadowplatform_malleable")
				instance_destroy();
		}

		for (var i = 0; i < array_length(static_shapes); i++) {
			var sh = static_shapes[i];
			var xscale = sh.image_xscale;
			var yscale = sh.image_yscale;
			var xx = sh.x;
			var yy = sh.y + lerp(0, 4, ys);
			generate_collider(li, xx, yy, xscale, yscale);
		}

		for (var i = 0; i < number_of_platforms; i++) {
			var sh = shape[i];
			var xscale = 2;
			var yscale = 4;

			if (shape[i].sprite_index == spr_dw_shadowplatform_2) {
				xscale = 4;
				yscale = 2;
			}

			if (shape[i].sprite_index == spr_dw_shadowplatform_3) {
				xscale = 6;
				yscale = 6;
			}

			if (shape[i].sprite_index == spr_dw_shadowplatform_4) {
				xscale = 4;
				yscale = 4;
			}

			var xx = (loc.x + (sh.x * 40)) - (20 * xscale);
			var yy = ((loc.y + (sh.y * 40)) - (20 * yscale)) + lerp(0, 4, ys);
			generate_collider(li, xx, yy, xscale, yscale);
		}

		ds_list_destroy(li);
	}
} else {
	refresh_blocks = true;
}

if (!instance_exists(obj_mainchara)) {
	abandon_focus = true;
} else if (abandon_focus) {
	obj_mainchara.cutscene = false;
	camreset = false;
	camfocus = false;
	abandon_focus = false;
}

if ((camreset || camfocus) && instance_exists(obj_mainchara)) {
	obj_mainchara.cutscene = true;
	var cx = camerax();
	var cy = cameray();
	var targ = scr_darkcameraideal();

	if (camfocus)
		targ = gcam;

	gcam.y = clamp((loc.y + (shape[targeted].y * 40)) - 240, gcam.toplimit, gcam.botlimit);
	var ease = {
		x: lerp_ease_in(cx, targ.x, 0.7, 3),
		y: lerp_ease_in(cy, targ.y, 0.7, 3)
	};

	if (abs(cx - ease.x) < 0.1)
		ease.x = cx;

	if (abs(cy - ease.y) < 0.1)
		ease.y = cy;

	camera_setxy(ease.x, ease.y);

	if (ease.x == cx && ease.y == cy) {
		if (camreset == true) {
			camreset = false;
			obj_mainchara.cutscene = false;
		}

		if (camfocus == true) {
			camfocus = false;
			obj_mainchara.cutscene = true;
		}
	}
}

depth = lerp(1000000, 14000000, array_get(scr_platswap_yscale(), 0));
