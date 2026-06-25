if (is_culled)
	exit;

var alpha = lerp(0, 1, con - 1);

if (alpha == 0)
	exit;

var hh = sprite_get_height(sprite_index);
var h = lerp(0, hh, con - 1);
draw_sprite_part_ext(sprite_index, image_index, 0, hh - h, sprite_width, h, x, y + ((hh - h) * image_yscale), image_xscale, image_yscale, image_blend, alpha);
