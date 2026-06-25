if (instance_exists(obj_plat_camera)) {
	x = obj_plat_camera.x;
	y = obj_plat_camera.y;
} else {
	x = camerax() + (0.5 * camerawidth());
	y = cameray() + (0.5 * cameraheight());
}

if (!global.pause_plat) {
	aquasiner += 0.1;
	sethsiner += 0.1;

	if (y == camera_last_y && y < 1000) {
		with (obj_plat_player) {
			other.sethy += (vspeed * 0.6);
			other.aquay += (vspeed * 0.6);
		}
	}
}

camera_last_y = y;
var blend = merge_color(c_white, scr_get_sunset_fade_color(), 0.6);
draw_sprite_ext(aquasprite, aqua_idx, ((x + aquax) - (0.5 * sprite_get_width(aquasprite))) + sprite_get_xoffset(aquasprite), ((y + aquay) - (0.5 * sprite_get_height(aquasprite))) + sprite_get_yoffset(aquasprite) + (sin(aquasiner) * 4), aquadir * aquascale, aquascale, 0, blend, 1);
draw_sprite_ext(sethsprite, seth_idx, x + sethx, y + sethy, sethdir * sethscale, sethscale, sethangle, blend, 1);
