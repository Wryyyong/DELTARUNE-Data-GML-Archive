var loop_height = 80 * image_yscale;

for (var i = 0; i < vine_loops; i++) {
	if ((vine_loops - i) < 1) {
		var amnt = vine_loops - i;
		var wid = sprite_get_width(spr_plat_twirlflower_vine_loop);
		var hei = sprite_get_height(spr_plat_twirlflower_vine_loop);
		var xoff = sprite_get_xoffset(spr_plat_twirlflower_vine_loop) * image_xscale;
		var yoff = sprite_get_yoffset(spr_plat_twirlflower_vine_loop) * image_yscale * amnt;
		draw_sprite_part_ext(spr_plat_twirlflower_vine_loop, 0, 0, hei * (1 - amnt), wid, hei * amnt, x - xoff, y - yoff - (i * loop_height), image_xscale, image_yscale, image_blend, image_alpha);
	} else {
		draw_sprite_ext(spr_plat_twirlflower_vine_loop, 0, x, y - (i * loop_height), image_xscale, image_yscale, 0, image_blend, image_alpha);
	}
}
