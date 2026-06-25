pressed = false;
stepbuffer = 0;
in_phase = false;
active_marker = -1;
currentphase = 0;
attractlist = [attract];
depth = 100000;
cutscene_mode = 0;
hue = 0;
u_texture = shader_get_sampler_index(shd_texscroll, "scroll_tex");
texture_rainbow = sprite_get_texture(spr_rainbow, 0);
u_time = shader_get_uniform(shd_texscroll, "time");
con = 0;
is_targeted = false;

on_press_function = function() {
	stepbuffer = stepbuffer_frames;

	if (!pressed) {
		pressed = true;
		sprite_index = spr_glowtile_on;

		with (obj_glowtile_puzzle_new) {
			if (puzzle_id == other.puzzle_id)
				stepsound_play = true;
		}
	}
};

if (string_count(",", attract) > 0)
	attractlist = string_split(attract, ",", false, 99);
