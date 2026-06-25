event_inherited();
performs_culling_checks = true;
cull_buffer = 10;
destroyoffscreen = false;
tolerance = 0;
active = 0;
image_alpha = 0;
timer = 0;
damage = 25;
target = 3;
neutralizable = true;
timer_inc = 1;
__visible = 1;
fusumadodge = instance_exists(obj_dw_fcastle_fusumadodge);
image_xscale = 2;
image_yscale = 2;
afterimage_struct = {
	image_angle: image_angle,
	image_xscale: image_xscale,
	image_yscale: image_yscale
};
image_speed = 0;
timer_inc_sine = 0;
timer_inc_sinetimer = 0;
rotation_speed = 0;
afterimage_particle_system = -4;

if (!behind_fusuma_only) {
	afterimage_particle_system = instance_create_depth(x, y, depth + 1, obj_custom_particle_system);
	afterimage_particle_system.shader = 1;
	afterimage_particle_system.blend_mode = 1;
	afterimage_particle_system.skip_fusuma = true;
	afterimage_particle_system.default_particle_data.fadeout_speed = 0.05;
	afterimage_particle_system.default_particle_data.sprite_index = sprite_index;
	afterimage_particle_system.default_particle_data.image_alpha = 0.2;
	afterimage_particle_system.image_blend = c_red;
}

coins = [];
coin_distance = 10;
remx = [];
remy = [];

add_coin_followers = function(arg0, arg1) {
	coin_distance = arg1;

	for (var i = 0; i < arg0; i++) {
		coins[i] = instance_create(0, 0, obj_plat_coin);
		coins[i].placed_in_room = true;
		coins[i].depth = depth + 1;
	}

	var dist = arg1 * (arg0 + 1);

	for (var i = 0; i < dist; i++) {
		remx[i] = x;
		remy[i] = y;
	}
};
