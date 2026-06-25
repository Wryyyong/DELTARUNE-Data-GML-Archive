ps = instance_create(x, y, obj_custom_particle_system);
ps.default_particle_data.sprite_index = spr_dw_garden_cuttableflowerpetals;
ps.default_particle_data.image_speed = 0;
ps.default_particle_data.image_alpha = 4;
ps.default_particle_data.friction = 0.2;
ps.default_particle_data.lifetime = 6;
ps.default_particle_data.fadeout_speed = 2/3;
ps.auto_cleanup = false;
effects_struct = {
	image_blend: c_white,
	hspeed: 0,
	vspeed: 0
};

spawn_effect = function(arg0, arg1, arg2, arg3) {
	ps.x = arg0;
	ps.y = arg1;
	ps.depth = arg3 - 10;
	var ang = random(33);

	for (var i = 0; i < 8; i++) {
		var dir = ((i / 8) * 360) + ang;
		effects_struct.image_blend = arg2;
		effects_struct.hspeed = lengthdir_x(8, dir);
		effects_struct.vspeed = lengthdir_y(8, dir) * 0.95;
		ps.emit(effects_struct);
	}
};
