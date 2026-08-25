draw_self();

if (obj_growtangle.image_xscale <= 0)
	draw_sprite_ext(spr_blue_boxcover, 0, obj_growtangle.x - 1, obj_growtangle.y, obj_growtangle.image_xscale * -1, obj_growtangle.image_yscale, 0, obj_growtangle.image_blend, 1);
