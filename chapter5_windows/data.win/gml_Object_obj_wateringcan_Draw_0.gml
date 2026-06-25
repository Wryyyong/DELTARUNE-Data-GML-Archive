if (mode == 1 && held) {
	if (ralsei != -4) {
		depth = ralsei.depth - 1;
		x = ralsei.x + 18;
		y = ralsei.y + 16;
		draw_self();
	}

	if (susie != -4)
		susie.image_alpha = 0;
} else if (!held || !dont_draw) {
	if (held && i_ex(obj_mainchara)) {
		if (obj_mainchara.sprite_index == spr_krisb_pirouette && (obj_mainchara.image_index % 6) >= 3)
			x += 12;
	}

	image_xscale = sign(image_xscale) * scale;
	image_yscale = scale;
	draw_self();
}

var true_engaged = waterduration > 2;

if (mode == 1) {
} else if (true_engaged) {
	var xx = abs(sprite_width) * (-facing + 2);

	with (obj_mainchara) {
		if (swordmode == 99 && fun == 0) {
			var spr = 362;

			if (!nopress) {
				spr = (other.facing == 1) ? other.right_walk_bow_sprite : other.left_walk_bow_sprite;
			} else {
				spr = (other.facing == 1) ? other.right_idle_sprite : other.left_idle_sprite;
				image_index = 1;
			}

			draw_sprite_ext(spr, image_index, x, y, image_xscale, image_yscale, 0, c_white, 1);

			if (!nopress)
				spr = (other.facing == 1) ? 665 : 3243;
			else
				spr = (other.facing == 1) ? 3218 : 3236;

			draw_sprite_ext(spr, image_index, x, y, image_xscale, image_yscale, 0, c_white, battlealpha);
		}
	}

	var xscale = scale;

	if (facing == 3)
		xscale = -scale;

	if (tap_watering)
		draw_sprite_ext(spr_wateringcanspray_big, (current_time / 100) % 3, x + xx + (14 * (facing - 2)), y - 20, sign(xscale) * 2, image_yscale, 0, image_blend, 1);
	else
		draw_sprite_ext(spr_wateringcanspray, (current_time / 100) % 3, x + xx, y - 20, sign(xscale) * 2, image_yscale, 0, image_blend, 1);
}
