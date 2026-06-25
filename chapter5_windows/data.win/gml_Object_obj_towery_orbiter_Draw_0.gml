var _xoff = (xoffset[hero] * image_xscale) / 2;
var _yoff = (yoffset[hero] * image_yscale) / 2;

if (room == room_plat_lab && scr_debug() && sunkus_kb_check_pressed(ord("V")))
	debug_view = !debug_view;

if (debug_view) {
	gpu_set_fog(true, c_red, 0, 1);
	draw_self_ext(undefined, undefined, finalx[hero], finaly[hero], 2, 2, undefined, undefined, 0.5);
	gpu_set_fog(true, c_yellow, 0, 1);
	draw_self_ext(undefined, undefined, truex - (xoffset[hero] * sign(image_xscale)), truey - (yoffset[hero] * sign(image_yscale)), sign(image_xscale) * 2, 2);
	gpu_set_fog(false, c_black, 0, 1);
}

var _flowerframe = flowerspin + (scr_loop(rotation, 360) / 10);
draw_sprite_ext(flower[hero], _flowerframe, x, y + _yoff, image_xscale, image_yscale, 0, c_white, 1);
draw_self_offset((-xoff * image_xscale) / 2, (-yoff * image_yscale) / 2);
flowerspin += (1/3);

if (debug_view) {
	draw_rectangle(x - _xoff, y - _yoff, x + _xoff, y + _yoff, true);

	if (image_yscale >= 2.9)
		draw_set_color(c_red);
	else if (image_yscale >= 2)
		draw_set_color(c_yellow);

	draw_text(x - abs(_xoff), y - _yoff - 16, string(image_yscale));
	draw_set_color(c_white);
	debug_print_persistent(id, string(image_yscale));
}

if (room == room_plat_lab && hero == 0) {
	var _tower_height = obj_flowery_towery.height;
	draw_sprite_ext(spr_flowery_shrug_downleft_jacket, 0, camerax() + 500, cameray() + 144 + (_tower_height * 1.1), 2, 2, 0, c_white, 1);
}
