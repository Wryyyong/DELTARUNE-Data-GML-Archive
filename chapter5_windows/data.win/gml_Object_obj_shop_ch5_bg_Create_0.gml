_timer = 0;
_bg_speed = 0;
_beat = scr_flag_get(1846) >= 2;
_sunsurf = -4;
i2_height = shader_get_uniform(shd_palettemapper_withwave, "paletteHeight");
i2_blend = shader_get_uniform(shd_palettemapper_withwave, "iBlend");
i2_wave = shader_get_uniform(shd_palettemapper_withwave, "iWave");
sun_glow_markers = [];

for (var i = 0; i < 2; i++) {
	var marker = instance_create(0, 0, obj_marker_fancy);
	marker.sprite_index = spr_shop_ch5_05;
	marker.depth = 0;
	marker.image_alpha = 0.35;
	marker.image_xscale = 1 + (0.1 * (i + 1));
	marker.image_yscale = 1 + (0.1 * (i + 1));
	marker.start_xscale = marker.image_xscale;
	marker.start_yscale = marker.image_yscale;
	marker.start_alpha = marker.image_alpha;
	array_push(sun_glow_markers, marker);
	marker.visible = 0;
}

_overlay_active = false;
_overlay_alpha = 1;
