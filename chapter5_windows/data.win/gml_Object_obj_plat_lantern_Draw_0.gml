if (is_culled)
	exit;

if (!surface_exists(glow_surface))
	glow_surface = surface_create(200, 200);

var timespeed = floor(current_time * 0.05) * 0.05;
surface_set_target(glow_surface);
draw_clear_alpha(c_black, 0);
draw_sprite_ext(spr_circle_256_aa, 0, 50, 50, 0.18 + (sin(timespeed * 1.1) * 0.02), 0.23 + (cos(timespeed * 0.9) * 0.023), 0, glowcolor2, 0.5);
draw_sprite_ext(spr_circle_256_aa, 0, 50, 50, 0.15 + (cos(timespeed * 0.95) * 0.015), 0.2 + (sin(timespeed * 1.05) * 0.02), 0, glowcolor1, 0.2);
surface_reset_target();
draw_set_blend_mode(bm_add);
draw_surface_ext(glow_surface, x - 100, y - 100, 2, 2, 0, c_white, 1);
draw_set_blend_mode(bm_normal);
draw_self();
