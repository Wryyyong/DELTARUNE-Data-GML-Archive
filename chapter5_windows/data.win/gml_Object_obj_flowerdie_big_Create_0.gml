petals_particle_system = instance_create_depth(x, y, depth, obj_custom_particle_system);
petals_particle_system.default_particle_data.gravity = 0.2;
petals_particle_system.default_particle_data.image_blend = c_gray;
petals_particle_system.default_particle_data.friction = 0.6;
petals_particle_system.default_particle_data.sprite_index = spr_falling_petal;
petals_particle_system.default_particle_data.image_alpha = 2;
petals_particle_system.default_particle_data.lifetime = 100;
petals_particle_struct = {
	hspeed: 0,
	vspeed: 0,
	fadeout_speed: 0.5,
	image_speed: 0,
	image_index: 0
};
use_image_speed = true;
image_angle = irandom(360);
scale = 1;
t = 0;
coindrops = 0;
paused = true;
colored = false;
shader = 38;
instant = false;
size = 2;
dir = irandom(359);
con = 0;
timer = 0;
image_start_speed = image_speed;
wall_smash = false;
mini_soundA = -4;
mini_soundB = -4;
