shader_replace_simple_set_hook(10);
shader_set_uniform_f(__grayscalefade, clamp01(1 - grayscale_blend));
draw_self();
shader_replace_simple_reset_hook();
