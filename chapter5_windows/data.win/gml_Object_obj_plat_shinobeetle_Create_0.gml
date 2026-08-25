event_inherited();
visible = 0;
scr_delay_var("visible", 1, 6);
con = 0;
timer = -shuriken_throw_timer_offset;
init = 0;
__floortex = -4;
shuriken_target_x = 0;
shuriken_target_y = 0;
parallaxer = 0;
fadecolor = scr_get_sunset_fade_color();

if (mode == 2) {
	parallaxer = 1;
	image_xscale = 1 * sign(image_xscale);
	image_yscale = 1;
	image_blend = merge_color(fadecolor, c_white, 0.2);
	entity_gravity = 0;
	con = 3;
	visible = 1;
} else {
	with (instance_create(x - 40, y - 10, obj_animation)) {
		sprite_index = spr_poof;
		image_xscale = 2;
		image_yscale = 2;
		image_speed = 0.5;
		depth = other.depth - 1;
	}

	snd_stop(snd_wing);
	snd_play(snd_wing);
}

get_real_x = function() {
	return x + (camerax() * parallaxer * 0.6);
};

get_real_y = function() {
	return y + (cameray() * parallaxer * 0.6);
};
