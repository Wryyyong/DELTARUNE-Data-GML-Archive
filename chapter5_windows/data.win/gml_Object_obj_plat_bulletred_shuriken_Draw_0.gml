if (is_culled)
	exit;

var xx = x + lengthdir_x(16 * image_xscale, image_angle);
var yy = y + lengthdir_y(16 * image_xscale, image_angle);

if (visible_outside_fusuma) {
	var rs = sign(rotation_speed);
	var i = sprite_width - 60;

	while (i > 0) {
		var xxx = x + lengthdir_x(i, image_angle);
		var yyy = y + lengthdir_y(i, image_angle);

		if (i < 66)
			draw_sprite_part_ext_rot(1406, 0, clamp(20 - i, 0, 40), 0, 80, 40, xxx, yyy, 2, 2, image_angle, image_blend, image_alpha);
		else
			draw_sprite_ext(spr_faqua_knife_turning, 0, xxx, yyy, 2, -2 * rs, image_angle + (5 * rs), image_blend, image_alpha);

		i -= 66;
	}

	if (should_draw_circle) {
		draw_sprite_ext(spr_circle_24x24, 0, x, y, 2, 2, 0, #FF006E, 1);
		draw_sprite_ext(spr_circle_24x24, 0, x, y, 1.6, 1.6, 0, #4809B5, 1);
	}
}
