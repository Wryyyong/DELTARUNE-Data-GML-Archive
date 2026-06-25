if (!init) {
	init = 1;
	var sprite_layer = layer_get_id("SIGN");
	var signsprite = findsprite(spr_dw_garden_exit, sprite_layer);

	if (global.lang == "ja") {
		if (layer_sprite_exists(sprite_layer, signsprite))
			layer_sprite_change(signsprite, spr_dw_garden_exit_ja);
	}
}
