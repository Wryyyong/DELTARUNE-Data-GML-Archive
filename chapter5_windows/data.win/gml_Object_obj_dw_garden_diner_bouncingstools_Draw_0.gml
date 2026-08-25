siner++;
var height = 32;
var count = 5;

for (var i = 0; i < count; i++)
	draw_sprite_ext(spr_facade_diner_stool_root, 0, x, 2 + y + (i * height), 2, 2, 0, c_white, 1);

swaytime = lerp(swaytime, 0, 0.1);

for (var i = 0; i < count; i++) {
	var xpos = clamp(scr_even((sin(siner / 1.4) * swaytime) / 2), -12, 12);
	var ypos = scr_even((cos((siner + (i * 40)) / 1.4) * swaytime) / 4);

	if ((i % 2) == 0) {
		xpos = -xpos;
		ypos = -ypos;
	}

	draw_sprite_ext(sprite_index, 0, x + xpos, 2 + y + ypos + (i * height), 2, 2, 0, c_white, 1);
}
