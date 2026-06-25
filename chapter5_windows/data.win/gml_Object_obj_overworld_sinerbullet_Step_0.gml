timer += timer_inc;
image_alpha = 1 - (2 * array_get(scr_platswap_yscale(), 0));
visible = image_alpha > 0;

if (timer >= 2) {
	if (image_alpha < 1)
		image_alpha += 0.1;

	if (image_alpha >= 1)
		active = 1;
}

var lx = x;
var spinrate = cos((timer * freq) + degtorad(offset + 45));

if (!custom) {
	x = xstart + (sin((timer * freq) + offset) * amp);
	image_yscale = sign(spinrate) * 2;
}

image_angle += (-spinrate * 40);

if (visible && (timer % 2) == 0) {
	afterimage_particle_system.x = x;
	afterimage_particle_system.y = y;
	afterimage_particle_struct.image_angle = image_angle;
	afterimage_particle_struct.image_xscale = image_xscale;
	afterimage_particle_struct.image_yscale = image_yscale;
	afterimage_particle_system.emit(afterimage_particle_struct);
}
