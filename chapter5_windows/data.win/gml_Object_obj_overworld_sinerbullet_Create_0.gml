event_inherited();
destroyoffscreen = false;
tolerance = 0;
active = 0;
image_alpha = 0;
timer = 0;
timer_inc = 1;
timer_inc_sine = 0;
damage = 18;
target = 3;
image_speed = 0;
custom = 0;
scr_darksize();
scr_depth(self, 30);
afterimage_particle_system = instance_create_depth(x, y, depth + 1, obj_custom_particle_system);
afterimage_particle_system.shader = 1;
afterimage_particle_system.skip_fusuma = true;
afterimage_particle_system.blend_mode = 1;
afterimage_particle_system.default_particle_data.fadeout_speed = 0.05;
afterimage_particle_system.default_particle_data.sprite_index = sprite_index;
afterimage_particle_system.default_particle_data.image_alpha = 0.3;
afterimage_particle_system.image_blend = c_red;
afterimage_particle_struct = {
	image_angle: image_angle,
	image_xscale: image_xscale,
	image_yscale: image_yscale
};
