depth = 11000;
ps = part_system_create();
ps2 = part_system_create();
pe = part_emitter_create(ps);
pe2 = part_emitter_create(ps2);
rate = -5;
whirl_rate = 0;
pregen = false;
surf = -4;
part_system_automatic_draw(ps2, false);
part_system_automatic_draw(ps, true);
part_system_automatic_update(ps, false);
part_system_automatic_update(ps2, false);
part_system_depth(ps, depth);
whirl_accel = 0.1;
whirl_accel_angle = 160;
whirl_speed_avg = 5.5;
surf_view1 = -4;
pt_petal = part_type_create();
part_type_sprite(pt_petal, 6127, true, true, true);
part_type_life(pt_petal, 280, 320);
part_type_direction(pt_petal, 225, 225, 0, 0);
part_type_speed(pt_petal, 5, 6, 0, 0.5);
part_type_gravity(pt_petal, 0.1, 160);
part_type_scale(pt_petal, 2, 2);
pt_petal_whirl = part_type_create();
part_type_sprite(pt_petal_whirl, 6127, true, true, true);
part_type_life(pt_petal_whirl, 140, 160);
part_type_direction(pt_petal_whirl, 225, 225, 0, 0);
part_type_speed(pt_petal_whirl, 7.5, 9, 0, 3);
part_type_gravity(pt_petal_whirl, whirl_accel, whirl_accel_angle);
part_type_scale(pt_petal_whirl, 2, 2);
transition_stage = 0;
transition_percent = 0;
transition_line_speed = whirl_speed_avg;
u_line_bottom = shader_get_uniform(shd_petalcut, "lineBottom");
u_line_top = shader_get_uniform(shd_petalcut, "lineTop");
line_x = 0;
line_x2 = 0;

finish_transition = function() {
	with (obj_marker) {
		if (sprite_index == spr_blocktree_block)
			instance_destroy();
	}

	with (obj_grassanim_new)
		instance_destroy();

	instance_create_depth(0, 0, 0, obj_grassanim_new, {
		layername: "TILES_GRASS_PINK"
	});
};
