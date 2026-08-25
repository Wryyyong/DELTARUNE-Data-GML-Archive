var ia = image_angle;
var alpha = image_alpha;

if (!global.pause_plat)
	afterimage_angle += 22;

shader_replace_simple_set_hook(41);
shader_set_uniform_f(u_forceColor, 1, 0, 0);
var i = 0;
image_alpha = min(image_alpha, 1) * 0.4;

repeat (3) {
	image_angle = afterimage_angle + (120 * i);
	draw_self();
	i++;
}

shader_replace_simple_reset_hook();
image_alpha = alpha;
image_angle = ia;
draw_self();
