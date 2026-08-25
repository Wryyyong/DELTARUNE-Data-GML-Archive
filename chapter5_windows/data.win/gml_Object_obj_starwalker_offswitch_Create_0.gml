myinteract = 0;
image_speed = 0;
belltimer = 0;
bellcon = 0;
image_xscale = 2;
image_yscale = 2;
scr_depth();
loc_check = 0;
can_plat_hit = true;

spawn_scissor = function(arg0, arg1, arg2, arg3) {
	var scissor = instance_create(arg0 + 20, arg1 + 20, obj_scissor_flower_chaser_scissor);
	scissor.image_blend = arg2;
	scissor.startspeed = 1;
	scissor.arena_puzzle_index = arg3;

	with (scissor)
		scr_delay_var("startspeed", 2, 80);

	if (image_blend == c_red)
		scissor.startdirection = 3;
	else
		scissor.startdirection = 1;

	scissor.nowdirection = scissor.startdirection;
	scissor.image_angle = 90 * scissor.nowdirection;
	scissor.flower_range = 20;
	scissor.despawn_when_stuck = 2;
	scissor.has_bulletarea = true;
	scissor.despawn_leniency = 6;
};
