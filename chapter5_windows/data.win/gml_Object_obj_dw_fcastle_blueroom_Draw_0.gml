if (!surface_exists(darken_surface))
	darken_surface = surface_create(50, 50);

var drew = false;

with (obj_savepoint) {
	drew = true;
	var xx = mean(bbox_left, bbox_right);
	var yy = mean(bbox_top, bbox_bottom);
	var alph = other.cover_alpha;
	surface_set_target(other.darken_surface);
	draw_clear_alpha(c_black, 1);
	gpu_set_blendmode_ext_sepalpha(bm_zero, bm_zero, bm_inv_src_color, bm_inv_src_color);
	draw_sprite_ext(spr_sneo_bigcircle, 0, 25, 22, 0.8 + (0.1 * sin(other.timer * 0.03)), 0.6 + (0.1 * sin(other.timer * 0.03)), 0, c_white, 1);
	gpu_set_blendmode(bm_normal);
	surface_reset_target();
	draw_surface_ext(other.darken_surface, xx - 50, yy - 50, 2, 2, 0, c_white, alph);
	draw_sprite_ext(spr_pxwhite, 0, 0, 0, xx - 50, room_height, 0, c_black, alph);
	draw_sprite_ext(spr_pxwhite, 0, xx + 50, 0, room_width - (xx + 50), room_height, 0, c_black, alph);
	draw_sprite_ext(spr_pxwhite, 0, xx - 50, 0, 100, yy - 50, 0, c_black, alph);
	draw_sprite_ext(spr_pxwhite, 0, xx - 50, yy + 50, 100, room_height - (yy + 50), 0, c_black, alph);
}

if (!drew)
	draw_sprite_ext(spr_pxwhite, 0, 0, 0, room_width, room_height, 0, c_black, cover_alpha);
