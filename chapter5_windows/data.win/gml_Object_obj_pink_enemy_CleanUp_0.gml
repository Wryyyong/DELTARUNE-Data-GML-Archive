with (obj_date_ui)
	instance_destroy();

with (obj_marker) {
	if (sprite_index == spr_board_loveheart)
		instance_destroy();
}

with (obj_date_controller)
	instance_destroy();

with (black_square_bg)
	instance_destroy();

with (black_square_bg2)
	instance_destroy();

snd_stop(snd_electroshock_loop);
snd_stop(snd_pink_stretch_2_troubled);
snd_stop(snd_pink_stretch_2_fixed);
