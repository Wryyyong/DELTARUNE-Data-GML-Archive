if (!surface_exists(app_surf))
	app_surf = surface_create(surface_get_width(application_surface), surface_get_height(application_surface));

surface_copy(app_surf, 0, 0, application_surface);
var cx = camerax();
var cy = cameray();
var cw = camerawidth();
var ch = cameraheight();
draw_sprite_ext(spr_pxwhite, 0, cx, cy, cw, ch, 0, c_black, 1);

if (track_camera) {
	x = (cx + (0.5 * cw)) - (0.5 * surface_get_width(app_surf) * image_xscale);
	y = (cy + (0.5 * ch)) - (0.5 * surface_get_height(app_surf) * image_yscale);
}

draw_surface_ext(app_surf, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
