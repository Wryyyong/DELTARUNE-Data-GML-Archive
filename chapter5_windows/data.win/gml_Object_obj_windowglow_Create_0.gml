pal = 8097;
siner = 0;
pal_index = 0.5 + (sin(obj_windowglow.siner) * 0.5);

function scr_windowlayercolour_start() {
	if (i_ex(obj_windowglow)) {
		if (event_number == 0)
			pal_swap_set(spr_churchwindow_palette, obj_windowglow.pal_index, false);
	}
}

function scr_windowlayercolour_end() {
	pal_swap_reset();
}

layer_script_begin(window_layer_name, scr_windowlayercolour_start);
layer_script_end(window_layer_name, scr_windowlayercolour_end);
