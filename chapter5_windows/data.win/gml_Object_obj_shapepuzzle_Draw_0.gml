if (!setupComplete) {
	puzzleWidth = sprite_get_width(sprite_index) * image_xscale;
	puzzleHeight = sprite_get_height(sprite_index) * image_yscale;
	puzzleSurfState = surface_create(puzzleWidth, puzzleHeight);
	surface_set_target(puzzleSurfState);
	draw_clear_alpha(c_black, 0);
	draw_sprite_ext(sprite_index, 1, 0, 0, image_xscale, image_yscale, image_angle, c_white, 1);
	var _buffer = buffer_create(puzzleWidth * puzzleHeight * 4, buffer_fixed, 1);
	buffer_get_surface(_buffer, puzzleSurfState, 0);
	bufferGoal = buffer_md5(_buffer, 0, buffer_get_size(_buffer));
	buffer_delete(_buffer);
	draw_clear_alpha(c_black, 0);
	surface_reset_target();
	setupComplete = true;
}

if (insideOnly && setupComplete && goalCheck) {
	with (obj_shapepuzzlepiece) {
		if (image_index == 6) {
			var _sideways = (image_angle % 180) != 0;
			var __x = x;
			var __y = y;
			var __yy = y;
			var __xx = x;

			if (_sideways) {
				__x = x + lengthdir_x(20, image_angle - 90);
				__yy = y + lengthdir_y(108, image_angle);
				__xx = x + lengthdir_x(106, image_angle - 90);
			} else {
				__y = y + lengthdir_y(20, image_angle - 90);
				__xx = x + lengthdir_x(108, image_angle);
				__yy = y + lengthdir_y(106, image_angle - 90);
			}

			if (min(__xx, __x) < other.x || max(__xx, __x) > (other.x + other.puzzleWidth) || min(__yy, __y) < other.y || max(__yy, __y) > (other.y + other.puzzleHeight))
				other.goalCheck = false;
		} else if (x < other.x || x > (other.x + other.puzzleWidth) || y < other.y || y > (other.y + other.puzzleHeight)) {
			other.goalCheck = false;
		}
	}
}

if (setupComplete && goalCheck) {
	if (!surface_exists(puzzleSurfState))
		puzzleSurfState = surface_create(puzzleWidth, puzzleHeight);

	var _xx = x;
	var _yy = y;
	surface_set_target(puzzleSurfState);
	draw_clear_alpha(c_black, 0);
	gpu_set_colorwriteenable(false, false, false, true);
	draw_sprite_ext(sprite_index, 1, 0, 0, image_xscale, image_yscale, image_angle, c_white, 1);
	gpu_set_colorwriteenable(true, true, true, true);
	gpu_set_blendmode_ext(bm_dest_alpha, bm_inv_dest_alpha);
	gpu_set_alphatestenable(true);

	with (obj_shapepuzzlepiece)
		draw_sprite_ext(sprite_index, image_index, x - _xx, y - _yy, image_xscale, image_yscale, image_angle, c_white, 1);

	surface_reset_target();
	gpu_set_alphatestenable(false);
	gpu_set_blendmode(bm_normal);
	var _buffer = buffer_create(puzzleWidth * puzzleHeight * 4, buffer_fixed, 1);
	buffer_get_surface(_buffer, puzzleSurfState, 0);
	var _currentState = buffer_md5(_buffer, 0, buffer_get_size(_buffer));

	if (_currentState == bufferGoal) {
		snd_play(snd_shadowpendant);
		goalHit = true;
		goalCheck = false;
		doSolve();
		scr_debug_print("Puzzle Completed");

		with (obj_shapepuzzlepiece)
			slowOff = true;
	}

	buffer_delete(_buffer);
}

draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, image_angle, image_blend, 0.25);

if (goalHit) {
	finalGlow = lerp(finalGlow, 0.7, 0.2);

	if (finalGlow > 0.69)
		finalGlow = 0.7;

	gpu_set_blendmode(bm_add);
	draw_sprite_ext(sprite_index, 1, x, y, image_xscale, image_yscale, image_angle, c_white, finalGlow);
	gpu_set_blendmode(bm_normal);

	with (obj_shapepuzzlepiece) {
		if (!slowOff)
			visible = false;
	}
}
