var drawtype = 0;

if (global.chapter == 5) {
	if (instance_exists(obj_dw_garden_secretfox))
		drawtype = 1;
}

if (drawtype == 0)
	draw_self();
else if (drawtype == 1)
	draw_sprite_ext(sprite_index, image_index, round(x), round(y), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
