layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
depth = -4;
kr_sprite = -4;
kr_imageindex = 0;
kr_alpha = 0;
overlay = -4;
flowers = [6109, 2003, 2499, 6509, 4616, 5823];
flowercolors = [16776960, 16711935, 4235519, 65535, 65280, 16711680];
floweryanim = 0;
flower_instances = [];
flower_angle = 0;
flower_accel = 0;
flower_radius = 140;
fl_actor = -4;
skipintro = false;
fl_actor_amp = 4;

create_flower = function(arg0) {
	flower_instances[arg0] = instance_create(0, 0, obj_marker_fancy);
	var pitch = 1.25;

	repeat (arg0)
		pitch *= 1.059;

	snd_play(snd_enemy_appear_quick, 1, pitch);

	with (flower_instances[arg0]) {
		index = arg0;
		sinertimer = 0;
		color = merge_color(other.flowercolors[arg0], c_white, 0.5);
		depthanchor = other.fl_actor.depth;
		image_speed = 0;
		sprite_index = other.flowers[arg0];
		scr_darksize();
		image_alpha = 0;
		scr_lerpvar("image_alpha", 0, 1.5, 15, -1, "out");

		draw_func = function() {
			d3d_set_fog(true, color, 0, 1);
			draw_self();
			d3d_set_fog(false, c_black, 0, 1);
			draw_self_ext(undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, image_alpha * image_alpha * 0.2);
		};
	}
};

dashspeed = 24;
playerinit = 0;
global.interact = 0;
global.start_in_platmode = false;

with (obj_caterpillarchara)
	instance_destroy();

with (obj_border_controller)
	hide_border(1);
