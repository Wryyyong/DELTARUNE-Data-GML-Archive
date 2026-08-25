if (y > scr_get_box(5))
	draw_sprite_ext(spr_omega_book, 0, x, y - 160, -image_xscale, image_yscale, -90, image_blend, image_alpha);
else
	draw_sprite_ext(spr_omega_book, 0, x, y + 20, image_xscale, image_yscale, -90, image_blend, image_alpha);
