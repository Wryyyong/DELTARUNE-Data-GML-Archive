wave_siner += 1;

for (var i = 0; i < wave_max; i++) {
	var modu = sin(wave_siner / 30) * lerp(-sprite_width / 3, 0, clamp(1 - (i / wave_max), 0, 1));
	var xoff = -((((i + 1) * 1.9) - (sprite_width * 2)) + modu) - (sprite_width * 2);
	var yoff = sin(wave_siner / (30 + (i / 80)));
	draw_sprite_part_ext(sprite_index, 0, sprite_width - i, 0, 2, sprite_height, min(x + xoff, x - 6), y + yoff, 2, 2, c_white, 1);
}
