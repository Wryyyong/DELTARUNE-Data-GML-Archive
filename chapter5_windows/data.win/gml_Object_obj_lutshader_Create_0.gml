strength = 1;
lut_slot = 1;
lut_shader = 14;
lut_texture = sprite_get_texture(spr_luts, lut_slot);
lut_surf = -1;
u_strength = shader_get_uniform(lut_shader, "strength");
u_texture = shader_get_sampler_index(lut_shader, "lut_tex");

set_lut = function(arg0) {
	lut_slot = arg0;
	lut_texture = sprite_get_texture(spr_luts, lut_slot);
};

screenshot_mode = false;
