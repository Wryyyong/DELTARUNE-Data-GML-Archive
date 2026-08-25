var cam_y = cameray() + 240;

if (!blast_radius) {
	if (sprite == spr_chasewall) {
		draw_sprite_ext(sprite, 0, (x - 110) + 104 + (sin(global.time * 0.05) * 4), (cam_y - 40) + (cos(global.time * 0.05) * 3), -2, -2, image_angle, image_blend, image_alpha);
		draw_sprite_ext(sprite, 0, x - 110 - (sin(global.time * 0.05) * 4), cam_y - (cos(global.time * 0.05) * 3), 2, 2, image_angle, image_blend, image_alpha);
	} else {
		draw_sprite_ext(sprite, 0, ((x - 110) + 104) - 32, chase_y, 4, 4, image_angle, image_blend, image_alpha);
	}
}

var count = 0;
var space = 10;
var border = 8;
var _cx = camerax();
var _cy = cameray();
showval(_cx + border, _cy + border + (count * space), "myspeed");
count++;
showval(_cx + border, _cy + border + (count * space), "topspeed");
count++;
showval(_cx + border, _cy + border + (count * space), "x");
count++;

if (blast_radius > 0) {
	var color = c_yellow;
	d_rectangle_color(camerax(), chase_y - blast_radius, camerax() + 640, chase_y + blast_radius, color, color, color, color, false);
}
