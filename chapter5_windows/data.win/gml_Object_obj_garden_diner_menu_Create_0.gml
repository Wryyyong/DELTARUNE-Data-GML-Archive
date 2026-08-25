dinermenu = scr_makenpc_fromasset(findsprite(spr_dw_garden_diner_interactableMenu, "NPCs"));

with (dinermenu) {
	marker.depth -= 300;

	if (instance_exists(obj_dw_fcastle_green_checkpoint))
		marker.depth -= 100;

	markerstick = false;
	sparkle = -10;
	siner = 0;
	issolid = false;
	alpha = 0;
	siner = 0;
	checked = false;
	shine = scr_marker_fancy(x - 4, y - 4, 4625);

	with (shine) {
		image_alpha = 0;
		checked = false;
		scr_darksize();
		image_blend = c_white;
		depth = other.marker.depth - 1;
		siner = 0;

		step_func = function() {
			var me = id;
			siner++;
			image_index += 0.125;
			var targ = (sin(siner / 30) * 0.5) + 0.8;

			with (obj_garden_diner_menu) {
				with (dinermenu) {
					if (myinteract != 0)
						targ = 0;

					if (checked)
						me.checked = true;
				}
			}

			if (checked)
				targ = 0;

			var targalpha = lerp(image_alpha, targ, 1/3);
			image_alpha = targalpha;

			if (checked) {
				if (image_alpha <= 0)
					instance_destroy();
			}
		};
	}
}
