if (is_culled)
	exit;

var ys = scr_platswap_yscale();
hook.visible = ys[0] > 0.99;

if (hook.visible) {
	hook.image_index = image_index;
	exit;
}

var y_offset = lerp(0, 0, ys[0]);
draw_sprite_part_ext(spr_plat_twirlflower_vine, 0, 0, 68 * short, sprite_get_width(spr_plat_twirlflower_vine), sprite_get_height(spr_plat_twirlflower_vine) - (68 * short), x - (0.5 * sprite_width), y + 36, image_xscale, image_yscale, image_blend, image_alpha);
var yscale_squish = lerp(1, 0, ys[0]);
y_offset += lerp(0, 20, ys[0]);
draw_sprite_ext(spr_plat_twirlflower_petals, 0, x, y + y_offset, image_xscale, image_yscale * yscale_squish, image_angle, image_blend, image_alpha);
draw_sprite_ext(spr_plat_twirlflower_petals, 1, x, y + y_offset, image_xscale, image_yscale * yscale_squish, image_angle, image_blend, image_alpha);
draw_sprite_ext(spr_plat_twirlflower_petals, 2, x, y + y_offset, image_xscale, image_yscale * yscale_squish, image_angle, image_blend, image_alpha);
var yscale_merge = lerp(1, 0.45, ys[0]);

if (ys[0] < 0.8) {
	y_offset -= lerp(0, 8, ys[0]);
	draw_sprite_ext(spr_plat_twirlflower_petals, 3, x, y + y_offset, image_xscale, image_yscale * yscale_merge, image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_plat_twirlflower_petals, 4, x, y + y_offset, image_xscale, image_yscale * yscale_merge, image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_plat_twirlflower_petals, 5, x, y + y_offset, image_xscale, image_yscale * yscale_merge, image_angle, image_blend, image_alpha);
} else {
	y_offset -= lerp(0, 20, ys[0]);
	draw_sprite_ext(spr_plat_twirlflower_petals, 6, x, y + y_offset, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_plat_twirlflower_petals, 7, x, y + y_offset, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_plat_twirlflower_petals, 8, x, y + y_offset, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
