var width = clamp(15 - abs(45 - timer), 0, 10);

if (width > 0) {
	draw_set_alpha(0.5);
	draw_set_color(c_red);
	var warn = ceil(width / 2);

	while (warn <= width) {
		d_rectangle(obj_growtangle.x - 70, obj_growtangle.y - warn, obj_growtangle.x + 71, obj_growtangle.y + warn, false);
		warn += 2;
	}

	draw_set_alpha(1);
	draw_set_color(c_white);
}

if (!surface_exists(my_surface))
	my_surface = surface_create(140, 140);

surface_set_target(my_surface);
draw_clear_alpha(c_black, 0);
draw_sprite_ext(spr_bullet_scissor_blade, 0, 57 + (bladescale * 3), 57, bladescale, -1, angle, c_white, 1);
gpu_set_blendenable(false);
draw_sprite_ext(spr_battlebg_0, 1, ceil(56.5 - ((obj_growtangle.x - x) / 2)), 58, 1, 2, 0, c_white, 0);
draw_sprite_ext(spr_battlebg_0, 0, ceil(56.5 - ((obj_growtangle.x - x) / 2)), 58, 1, 2, 0, c_white, 0);
gpu_set_blendenable(true);
draw_sprite_ext(spr_bullet_scissor_blade, 0, 57 + (bladescale * 3), 59, bladescale, 1, -angle, c_white, 1);
draw_sprite_ext(spr_bullet_scissor_handle, 0, 57, 58 - bladescale, 1, -bladescale, -angle, c_white, 1);
draw_sprite_ext(spr_bullet_scissor_handle, 0, 57, 58 + bladescale, 1, bladescale, angle, c_white, 1);
gpu_set_blendmode_ext_sepalpha(bm_src_color, bm_inv_src_alpha, bm_zero, bm_dest_alpha);
draw_sprite_ext(spr_bullet_scissor_blade, 1, 57 + (bladescale * 3), 59, bladescale, 1, -angle, c_white, 1);
draw_sprite_ext(spr_bullet_scissor_blade, 1, 57 + (bladescale * 3), 57, bladescale, -1, angle, c_white, 1);
draw_sprite_ext(spr_bullet_scissor_handle, 1, 57, 58 - bladescale, 1, -bladescale, -angle, c_white, 1);
draw_sprite_ext(spr_bullet_scissor_handle, 1, 57, 58 + bladescale, 1, bladescale, angle, c_white, 1);
gpu_set_blendmode(bm_normal);
surface_reset_target();
draw_surface_ext(my_surface, ((x - lengthdir_x(58 * xscale, image_angle)) + lengthdir_x(58 * yscale, image_angle + 90) + random(shake)) - (shake / 2), ((y - lengthdir_y(58 * yscale, image_angle - 90)) + lengthdir_y(58 * xscale, image_angle + 180) + random(shake)) - (shake / 2), xscale, yscale, image_angle, c_white, image_alpha);
