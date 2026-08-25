if (state != current_state) {
	state = current_state;
	state_init = false;
	anim_timer = 0;
	anim_index = 0;
	anim_speed = 0;
	pause_anim = false;
}

if (state == 0) {
	if (!state_init) {
		current_state = state;
		state_init = true;
	}

	anim_timer++;

	if ((anim_timer % 8) == 1)
		anim_index = choose(0, 1);

	if ((anim_timer % 2) == 1) {
		mic_offset_x = choose(-2, -1, 0);
		x = xstart + choose(-1, 0, 1);
		y = ystart + choose(-1, 0, 1);
	}

	if ((anim_timer % 32) == 1)
		current_sprite_index = (choose(0, 1) == 0) ? spr_burgerpants_mic_base : spr_burgerpants_mic_base_surprised;

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
	draw_sprite_ext(spr_burgerpants_mic_stand, 0, xstart + mic_offset_x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 1) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_mic_base_scared;
		anim_index = 0;
		current_state = state;
		state_init = true;
	}

	anim_timer++;

	if ((anim_timer % 2) == 1) {
		mic_offset_x = choose(-2, -1, 0);
		x = xstart + choose(-1, 0, 1);
		y = ystart + choose(-1, 0, 1);
	}

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
	draw_sprite_ext(spr_burgerpants_mic_stand, 0, xstart + mic_offset_x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 2) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_mic_base_scared;
		anim_index = 1;
		scr_emote("!", 30);
		current_state = state;
		state_init = true;
	}

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
	draw_sprite_ext(spr_burgerpants_mic_stand, 0, xstart + mic_offset_x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 3) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_mic_base_square;
		anim_index = 0;
		current_state = state;
		state_init = true;
	}

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
	draw_sprite_ext(spr_burgerpants_mic_stand, 0, xstart + mic_offset_x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 4) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_point_excite;
		anim_index = 0;
		snd_play(snd_wing);
		scr_shakeobj();
		current_state = state;
		state_init = true;
	}

	anim_timer++;

	if (!pause_anim) {
		if ((anim_timer % 4) == 1)
			anim_index = choose(0, 1);
	} else {
		anim_index = 1;
	}

	draw_sprite_ext(current_sprite_index, anim_index, x, y + 8, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 5) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_mic_sing;
		anim_index = 0;
		var start_x = x + 8 + irandom(10);
		var start_y = y + 10;
		var note_marker = scr_marker(start_x, start_y, spr_musical_notes_small);
		note_marker.depth = depth - 10;
		note_marker.image_alpha = 0;
		var note_speed = 1;
		scr_lerp_var_instance(note_marker, "image_alpha", 0, 1, 10 * note_speed);
		scr_lerp_var_instance(note_marker, "x", start_x, start_x - 20 - irandom(10), 30 * note_speed);
		scr_lerp_var_instance(note_marker, "y", start_y, start_y - (30 + irandom(10)), 30 * note_speed);

		with (note_marker)
			scr_script_delayed(scr_lerp_var_instance, 11 * note_speed, id, "image_alpha", 1, 0, 10 * note_speed);

		scr_doom(note_marker, 61 * note_speed);
		current_state = state;
		state_init = true;
	}

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 6) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_square;
		anim_index = 0;
		current_state = state;
		state_init = true;
	}

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 7) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_point_excite_no_mic;
		anim_index = 0;
		snd_play(snd_wing);
		scr_shakeobj();
		current_state = state;
		state_init = true;
	}

	anim_timer++;

	if (!pause_anim) {
		if ((anim_timer % 4) == 1)
			anim_index = choose(0, 1);
	} else {
		anim_index = 1;
	}

	draw_sprite_ext(current_sprite_index, anim_index, x, y + 12, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 8) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_nervous;
		anim_index = 0;
		current_state = state;
		state_init = true;
	}

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 9) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_shocked;
		anim_index = 0;
		current_state = state;
		state_init = true;
	}

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 10) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_mic_base_surprised;
		anim_index = 0;
		current_state = state;
		state_init = true;
	}

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
	draw_sprite_ext(spr_burgerpants_mic_stand, 0, xstart + mic_offset_x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 11) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_big_mad_start;
		anim_index = 0;
		current_state = state;
		state_init = true;
		xstart = x;
		ystart = y;
		scr_lerpvar("x", x, x - 10, 6);
	}

	anim_timer++;

	if (anim_timer == 56)
		anim_index = 1;

	if (anim_timer >= 10) {
	}

	if (anim_timer >= 45)
		current_state = 12;

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 12) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_big_mad;
		anim_index = 0;
		current_state = state;
		state_init = true;
		scr_lerpvar("x", x, xstart, 6);
		scr_shakeobj_ext(id, 10, 5, 1, 0.5);
	}

	anim_timer++;

	if (anim_timer >= 14 && !pause_anim) {
		if ((anim_timer % 2) == 1) {
			x = xstart + choose(-1, 0, 1);
			y = ystart + choose(-1, 0, 1);
		}
	}

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 13) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_quit;
		anim_index = 0;
		current_state = state;
		state_init = true;
	}

	anim_timer++;

	if (anim_timer == 12) {
		anim_index = 1;
		scr_shakeobj();
	}

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 14) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_slide;
		anim_index = 0;
		anim_timer = 0;
		current_state = state;
		state_init = true;
		scr_lerpvar("x", x, x + 8, 6);
	}

	anim_timer++;

	if (anim_timer == 12)
		anim_index = 1;

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 15) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_slide_hover_hand;
		anim_index = 0;
		current_state = state;
		state_init = true;
	}

	if (!pause_anim) {
		anim_timer += 0.1;
		anim_index = anim_timer;
	}

	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
} else if (state == 16) {
	if (!state_init) {
		current_sprite_index = spr_burgerpants_flap;
		anim_index = 0;
		current_state = state;
		state_init = true;
	}

	anim_timer += 0.4;
	anim_index = anim_timer;
	draw_sprite_ext(current_sprite_index, anim_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
}
