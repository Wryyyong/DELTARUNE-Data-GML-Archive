scr_get_vxy(0);
var _x = x;
var _y = y + 20;
draw_self();

if (deathcon == 1) {
	shader_replace_simple_set_hook(41);
	var alpha = timer / 15;
	shader_set_uniform_f(u_forceColour, 1, 1, 1);

	with (back_spr)
		draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, alpha);

	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, alpha);
	shader_replace_simple_reset_hook();
}
