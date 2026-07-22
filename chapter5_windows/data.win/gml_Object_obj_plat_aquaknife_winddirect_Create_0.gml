event_inherited();
speed = 5;
hitstop_value = 0;
direction = 0;
wind_direction = 0;
image_angle = direction;
lifetime = 150;
image_xscale = 2;
image_yscale = 2;
init = 0;
performs_culling_checks = true;
cull_buffer = 20;
particle_struct = -4;
afterimage_system = -4;
blurtimer = 0;
blurry = false;
image_speed = 0.25;
double_swipe = false;
was_onscreen = false;
redirected = false;
force_direction = false;
con = 0;
timer = 0;
wind_spin = random_range(-5, 5);
homing = false;
split = false;
target_player = false;

do_contact_kill = function() {
	with (scr_plat_vfx(3608)) {
		die_animend = 1;
		depth -= 1;
	}
};
