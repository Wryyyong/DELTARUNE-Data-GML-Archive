if (visible_is_active && !visible)
	exit;

if (parallax_depth == 0)
	image_blend = merge_color(#8F8F8F, true_image_blend, important_blend);

sprite_image_index += image_speed;
draw_sprite_ext(sprite_draw, sprite_image_index % sprite_get_number(sprite_draw), (x - (sprite_offset_x * image_xscale)) + shakex, (y - (sprite_offset_y * image_yscale)) + shakey, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

if (fog_alpha > 0) {
	d3d_set_fog(true, fog_blend, 0, 1);
	draw_sprite_ext(sprite_draw, sprite_image_index % sprite_get_number(sprite_draw), (x - (sprite_offset_x * image_xscale)) + shakex, (y - (sprite_offset_y * image_yscale)) + shakey, image_xscale, image_yscale, image_angle, image_blend, image_alpha * fog_alpha);
	d3d_set_fog(false, fog_blend, 0, 1);
}
