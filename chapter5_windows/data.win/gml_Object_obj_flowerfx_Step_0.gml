if (global.pause_plat && instance_exists(obj_plat_player))
	exit;

if (mode == 0) {
	move_lerp_timer = min(move_lerp_timer + 1, move_lerp_time);
	x = lerp_ease_out(start_x, target_x, move_lerp_timer / move_lerp_time, 2);
	y = lerp_ease_out(start_y, target_y, move_lerp_timer / move_lerp_time, 2);
	alpha_lerp_timer = min(alpha_lerp_timer + 1, alpha_lerp_time);
	image_alpha = lerp_ease_in(0, 1, alpha_lerp_timer / alpha_lerp_time, 3);
} else {
	move_lerp_timer = min(move_lerp_timer + 1, move_lerp_time);
	x = lerp_ease_inout(start_x, target_x, move_lerp_timer / move_lerp_time, 2);
	y = lerp_ease_inout(start_y, target_y, move_lerp_timer / move_lerp_time, 2);
	alpha_lerp_timer = min(alpha_lerp_timer + 1, alpha_lerp_time);
	image_alpha = lerp_ease_inout(1, 0, alpha_lerp_timer / alpha_lerp_time, 2);

	if (image_alpha <= 0)
		instance_destroy();
}
