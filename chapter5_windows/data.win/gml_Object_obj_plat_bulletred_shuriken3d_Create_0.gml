event_inherited();
performs_culling_checks = true;
cull_buffer = 100;
image_angle = 45;
_dir = 45;
sprite_index = spr_plat_enm_shuriken_3d;
image_speed = 1;
timer = 0;
con = 0;
init = 0;
startdepth = 0;
image_xscale = 0.2;
image_yscale = 0.2;
throwheight = 0;
damage = 0;
neutralized = 99999;
neutralizable = true;
fadecolor = c_black;
image_blend = merge_color(fadecolor, c_white, 0.2);
shuriken_target_x = x + 100;
shuriken_target_y = y + 100;
target_depth = depth;
throw_direction = 1;
shuriken_targetflag = "";
swingsound = -4;
parallaxer = 1;
timerlerp = 0;

get_real_x = function() {
	return x + (camerax() * parallaxer * 0.6);
};

get_real_y = function() {
	return y + (cameray() * parallaxer * 0.6);
};
