stage = 0;
tick = 0;
spread_range = 500;
stage1_tickrate = 14;
stage2_overwhelm = 0;
pink_alpha = 0;
u_line_bottom = shader_get_uniform(shd_petalcut, "lineBottom");
u_line_top = shader_get_uniform(shd_petalcut, "lineTop");
depth = 11000;

drop_petal = function(arg0, arg1, arg2 = false, arg3 = -4, arg4 = 0.2, arg5 = false) {
	var _scale = 2;
	var _petal = instance_create_depth(arg0, arg1, depth - 100 - (_scale * 10), obj_marker_doomed, {
		image_xscale: _scale,
		image_yscale: _scale,
		sprite_index: spr_spin_petal,
		image_speed: random(0.2) + 0.1,
		gravity_direction: 155 + random(10),
		vspeed: 6,
		hspeed: -3,
		gravity: 0.15,
		image_blend: merge_color(c_white, c_black, random(0.25))
	});
	_petal.alarm[0] = 120;
};

petal_cut_lineend = 480;
petal_cut_surf = -4;
petal_cut_xbuffer = 40;

generate_petal_cut_surf = function() {
	petal_cut_surf = surface_create(640, 480);
	surface_set_target(petal_cut_surf);
	draw_clear_alpha(c_white, 0);
	var _rows = 24;

	for (var i = 0; i < _rows; i++) {
		var _rowpercent = i / _rows;

		repeat (4)
			draw_sprite_ext(spr_spin_petal, irandom(4), (petal_cut_xbuffer + (_rowpercent * petal_cut_lineend) + random_range(-25, 25) + (sin(_rowpercent * pi) * 25)) - (_rowpercent * 20), (_rowpercent * 480) + random_range(-25, 25), 2, 2, 0, c_white, 1);

		repeat (18)
			draw_sprite_ext(spr_spin_petal, irandom(4), (petal_cut_xbuffer + (_rowpercent * petal_cut_lineend) + (random_range(-25, 25) * 2) + (sin(_rowpercent * pi) * 25)) - (_rowpercent * 20), (_rowpercent * 480) + random_range(-25, 25), 2, 2, 0, c_white, 1);

		repeat (8)
			draw_sprite_ext(spr_spin_petal, irandom(4), (petal_cut_xbuffer + (_rowpercent * petal_cut_lineend) + (random_range(-85, 85) * 3) + (sin(_rowpercent * pi) * 25)) - (_rowpercent * 20), (_rowpercent * 480) + random_range(-45, 45), 2, 2, 0, c_white, random_range(0.7, 1));
	}

	surface_reset_target();
};
