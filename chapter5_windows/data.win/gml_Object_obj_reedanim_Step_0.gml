timer++;

for (var i = 0; i < reed_count; i++) {
	if (((timer + (32 * i)) % 30) == 0 && irandom(10) == 1)
		layer_sprite_speed(reeds[i], choose(-0.05, -0.1, 0.1, 0.05));
	else if (((timer + (32 * i)) % 200) == 60)
		layer_sprite_speed(reeds[i], 0);
}
