if (keyboard_check(vk_numpad4))
	facing = 0;

if (keyboard_check(vk_numpad6))
	facing = 1;

event_inherited();
var sc = abs(fake_height) / 10;
var fy = fake_height * 2;
draw_sprite_ext(spr_dropshadow, 0, bbox_left + (0.5 * (bbox_right - bbox_left)), bbox_bottom, image_xscale * 2 * sc, image_yscale * sc, 0, c_black, 0.2);
var rfacing_off = 88;

if (drawaura) {
	specialspritecase = 0;
	drawx = 0;
	fakescale = abs(fakescale);

	if (facing == 1) {
		fakescale = -abs(fakescale);
		drawx = rfacing_off;
	}

	drawsiner += 0.25;
	var remx = x;
	x += drawx;
	superscalexb = 1;
	drawx = 0;
	drawscale = 1;
	xoff = 0;

	if (facing == 1)
		drawscale = -1;

	drawsiner += 0.25;
	tempx = x;
	x += drawx;
	superscalex = 0;
	superdrawx = 0;
	superscalexb = 1;

	if (facing == 1) {
		superscalex = -4;
		superscalexb = -1;
		superdrawx = -sprite_width * 2;
		xoff = 0;
	}

	gpu_set_blendmode(bm_add);

	for (var i = 0; i < 5; i++) {
		var aura = (i * 9) + ((drawsiner * 3) % 9);
		var aurax = (aura * 0.75) + (sin(aura / 4) * 4);
		var auray = 45 * scr_ease_in(aura / 45, 1);
		var aurayscale = min(80 / sprite_height, 1);
		draw_sprite_ext(sprite_index, image_index, x - xoff - ((aurax / 180) * drawscale * sprite_width), (y - ((auray / 82) * sprite_height * aurayscale)) + fy, (image_xscale + (aurax / 36)) * drawscale, image_yscale + ((auray / 36) * aurayscale), image_angle, c_red, image_alpha * (1 - (auray / 45)) * 0.5 * auraalph);
	}

	gpu_set_blendmode(bm_normal);
	scr_draw_outline_ext(sprite_index, image_index, x - xoff, y + fy, image_xscale * drawscale, image_yscale, image_angle, c_red, image_alpha * 0.3, 2 * auraalph);
	x = tempx;
	mymidx = x + (sprite_width / 2);
	mymidy = y + ((bbox_bottom - y) / 2) + fy;
	x = remx;
}

if (facing == 0)
	draw_sprite_ext(sprite_index, image_index, x, y + fy, 2, 2, 0, image_blend, image_alpha);
else
	draw_sprite_ext(sprite_index, image_index, x + rfacing_off, y + fy, -2, 2, 0, image_blend, image_alpha);

if (scr_debug()) {
	var fbox = {
		x1: (x + 26) - 20,
		x2: x + 26 + 36 + 20,
		y1: (y + 102) - 40,
		y2: (y + 102 + 26) - 10
	};
}
