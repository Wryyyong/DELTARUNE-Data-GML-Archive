if (!surface_exists(surf))
	surf = surface_create(640, 480);

surface_set_target(surf);
draw_clear_alpha(c_white, 0);
part_system_drawit(ps2);
surface_reset_target();
draw_surface(surf, camerax(), cameray());
