if (obj_dw_fcastle_foyer.is_new_mode) {
	if (con == 2)
		draw_surface_mask();
}

var chainspeed = 0.0075;
var chainspeed2 = 0.075;
var i = chain_y - 46;

while (i > cameray()) {
	draw_sprite_ext(spr_fcastle_foyer_chain, 0, (xstart - 2) + (sin((chain_sway_timer * chainspeed2) + (i * chainspeed)) * 2), i, 2, 2, 0, image_blend, image_alpha);
	i -= 20;
}

var xx = x;
var yy = y;

if (shake > 0) {
	x += random_range(-shake, shake);
	y += random_range(-shake, shake);
}

if (con == 0)
	x += (sin((chain_sway_timer * chainspeed2) + (y * chainspeed)) * 2);

draw_self();
x = xx;
y = yy;
