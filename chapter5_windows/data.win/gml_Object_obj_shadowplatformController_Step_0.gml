if (!init) {
	init = true;

	with (obj_shadowplatform_interactable)
		other.number_of_platforms = array_length(platforms);

	shape = [];

	with (obj_shadowplatform_interactable) {
		for (var i = 0; i < array_length(platforms); i++) {
			var data = findspriteinfo(platforms[i], other.lay);
			array_push(other.shape, data);
		}
	}

	var preshadow_layer = layer_get_id("PLATFORMPRESHADOWS");

	if (layer_exists(preshadow_layer)) {
		var elements = layer_get_all_elements(preshadow_layer);

		for (var i = 0; i < array_length(elements); i++) {
			other.static_shapes[i] = {
				x: layer_sprite_get_x(elements[i]),
				y: layer_sprite_get_y(elements[i]),
				image_xscale: layer_sprite_get_xscale(elements[i]),
				image_yscale: layer_sprite_get_yscale(elements[i]),
				sprite_index: layer_sprite_get_sprite(elements[i])
			};
		}
	}

	loadBitmask();

	for (var i = 0; i < array_length(shape); i++) {
		if ((global.flag[x_flag] + global.flag[y_flag]) == 0) {
			shape[i].x = round((shape[i].x - loc.x) / 40);
			shape[i].y = round((shape[i].y - loc.y) / 40);
		} else {
			var locz = loadBitmask();

			for (var ii = 0; ii < array_length(shape); ii++) {
				shape[ii].x = locz.xbit[ii] - hbuff;
				shape[ii].y = locz.ybit[ii] - vbuff;
			}
		}

		shape[i].xprevious = shape[i].x;
		shape[i].yprevious = shape[i].y;
	}
}

siner++;
alpha_siner++;

if (resetcon == 1) {
	resettimer++;

	if (resettimer == 1)
		snd_play(snd_bell);

	if (resettimer >= 4) {
		with (obj_plat_fusumawall) {
			if (destroyed && recoverable) {
				destroyed = false;
				con = 0;
				mask_index = -4;

				if (has_collision) {
					block = instance_create(x, y + sprite_height, obj_solidblocksized);
					block.image_xscale = 0.5 * image_xscale;
					block.image_yscale = 0.05;
				}
			}
		}

		var shapez = [];

		with (obj_shadowplatform_interactable) {
			for (var i = 0; i < array_length(platforms); i++)
				array_push(shapez, findspriteinfo(platforms[i], other.lay));
		}

		number_of_platforms = array_length(shapez);

		for (var i = 0; i < array_length(shapez); i++) {
			shape[i].xprevious = shape[i].x;
			shape[i].yprevious = shape[i].y;
			shape[i].newx = round((shapez[i].x - loc.x) / 40);
			shape[i].newy = round((shapez[i].y - loc.y) / 40);
			shape[i].sprite_index = shapez[i].sprite_index;
		}

		if (!camreset)
			camfocus = true;

		resettimer = 0;
		resetcon = 2;
	}
}

if (resetcon == 2) {
	resettimer++;
	var lerper = ease_inout_quad(resettimer / 15, 0, 1, 1);

	for (var i = 0; i < number_of_platforms; i++) {
		shape[i].x = lerp(shape[i].xprevious, shape[i].newx, lerper);
		shape[i].y = lerp(shape[i].yprevious, shape[i].newy, lerper);
	}

	if (resettimer >= 15) {
		resettimer = 0;
		resetcon = 0;
	}
}

with (bell) {
	if (myinteract == 3) {
		with (marker)
			scr_lerpvar("image_index", 0, 6, 14, 1, "out");

		global.interact = 1;
		myinteract = 0;
		other.resetcon = 1;
	}
}
