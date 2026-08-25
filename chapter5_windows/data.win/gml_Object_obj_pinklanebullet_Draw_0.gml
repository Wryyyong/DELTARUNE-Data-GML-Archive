var _dist = 2;
var _alpha_a = 0.08333333333333333 + (0.16666666666666666 * clamp(speed / 10, 0, 1));
var _alpha_b = 0.041666666666666664 + (0.08333333333333333 * clamp(speed / 10, 0, 1));

if (mask_index != -1) {
	draw_sprite_ext(mask_index, -1, x - lengthdir_x(speed * _dist * 2, direction), y - lengthdir_y(speed * _dist * 2, direction), image_xscale, image_yscale, image_angle, c_white, min(image_alpha, _alpha_b));
	draw_sprite_ext(mask_index, -1, x - lengthdir_x(speed * _dist * 1, direction), y - lengthdir_y(speed * _dist * 1, direction), image_xscale, image_yscale, image_angle, c_white, min(image_alpha, _alpha_a));
	draw_sprite_ext(mask_index, -1, x, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
} else {
	draw_sprite_ext(sprite_index, -1, x - lengthdir_x(speed * _dist * 2, direction), y - lengthdir_y(speed * _dist * 2, direction), image_xscale, image_yscale, image_angle, c_white, min(image_alpha, _alpha_b));
	draw_sprite_ext(sprite_index, -1, x - lengthdir_x(speed * _dist * 1, direction), y - lengthdir_y(speed * _dist * 1, direction), image_xscale, image_yscale, image_angle, c_white, min(image_alpha, _alpha_a));
	draw_self();
}
