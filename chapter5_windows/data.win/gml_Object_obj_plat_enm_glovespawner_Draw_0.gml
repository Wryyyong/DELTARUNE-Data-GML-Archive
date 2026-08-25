draw_sprite_ext(spr_forange_glove_spawner_stem, 0, x, y + 4, image_xscale, image_yscale, 0, image_blend, image_alpha);
event_inherited();

if (con == 1 && i_ex(obj_plat_player))
	draw_sprite_ext(spr_gradient20, 0, x, y, 2, 2, hit_angle, c_orange, 0.5);
