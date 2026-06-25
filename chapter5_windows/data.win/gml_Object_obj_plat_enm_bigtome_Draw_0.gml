if (state != 0 && variant != 4)
	circle_alpha = scr_approach(circle_alpha, 0, 0.2);

if (circle_alpha > 0) {
	var scale = (orbit_radius / 37.5) * 0.75;
	var xx = lerp(x, bullet_target_x, orbiting_bullets_lerp);
	var yy = lerp(y, bullet_target_y, orbiting_bullets_lerp);
	draw_sprite_ext(spr_sheary_circle, 0, xx, yy, scale, scale, orbit_oscillation_timer * 3.5, c_purple, 0.5 * circle_alpha);
}

event_inherited();
