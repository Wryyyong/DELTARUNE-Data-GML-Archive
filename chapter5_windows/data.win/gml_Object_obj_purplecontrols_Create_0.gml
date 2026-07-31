life_time = 0;
mode = 1;
difficulty = 0;
hits = 0;
made = 0;
press_l = 0;
press_r = 0;
press_u = 0;
press_d = 0;
buffer_l = 0;
buffer_r = 0;
buffer_u = 0;
buffer_d = 0;
long_buffer_l = 0;
long_buffer_r = 0;
long_buffer_u = 0;
long_buffer_d = 0;
buffer_boost = 0;
lane_x = 1;
lane_y = 1;
x_ongrid = 0;
y_ongrid = 0;
x_target = 0;
y_target = 0;
grid_direction = 0;
lane_scroll = 0;
tunnel_lifetime = 0;
tunnel_timer = 0;
var i = 8;

repeat (8) {
	i--;
	tunnel_radius[i] = 0;
}

tunnel_lane_layer = 0;
tunnel_lane_direction = 270;
tunnel_speed_base = 0;
tunnel_speed = 0;
array_stars_x[5] = 0;
array_stars_y[5] = 0;
pattern_phase = 0;
pattern_time = 0;
pattern_direction = 270;
rotate_travel = 0;
rotate_speed = 0;
heart_angle = 0;
heart_travel = 0;
tire_lift_activated = false;
tire_y = 0;
iframes = 0;
box_momentum = 0;
rotate_momentum = 0;
super = 0;
node_id = -4;
heartshake_x = 0;
heartshake_y = 0;
heartbump_x = 0;
heartbump_y = 0;
bg_pulse = 99;
x_shake = 0;
bg_y = -27;
squished = 0;
tutorial_time = 0;
arrow_alpha = -2;
arrow_dir = 0;
can_spin = true;
can_move = true;
ds_bullet_list = ds_list_create();
surface_effect = surface_create(32, 32);
surface_free(surface_effect);
surface_box = surface_create(32, 32);
surface_free(surface_box);
growtangle_xscale = 1;
growtangle_yscale = 1;

with (obj_growtangle) {
	other.growtangle_xstart = x;
	other.growtangle_ystart = y;
	other.growtangle_xscale = image_xscale;
	other.growtangle_yscale = image_yscale;
}

boundaryup = 0;
superchargetimer = 0;
chargeshotcount = 0;
disableslow = 0;

if (button2_h())
	disableslow = 1;

remove_slow_z_buffer = 40;
