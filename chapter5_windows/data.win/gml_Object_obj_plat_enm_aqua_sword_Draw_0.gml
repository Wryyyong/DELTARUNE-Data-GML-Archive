event_inherited();

if (hassword && !is_stunned)
	draw_sprite_ext(knife_smear ? spr_faqua_yellowknife_swing : spr_faqua_yellowknife, 0, x, y, image_xscale, image_yscale, knife_angle, image_blend, image_alpha);
