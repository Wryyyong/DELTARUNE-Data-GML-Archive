if (hp < 0)
	hp = 0;

draw_self();

if (hp == 5)
	image_index = 0;

if (hp == 4)
	image_index = 1;

if (hp == 3)
	image_index = 2;

if (hp == 2)
	image_index = 3;

if (hp == 1)
	image_index = 4;

if (hp == 0)
	image_index = 5;

if (flash > 0) {
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, merge_color(c_lime, c_green, 0.5), flash);
	flash -= 0.2;
}
