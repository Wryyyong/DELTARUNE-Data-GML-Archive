if (ds_list_size(battle_data) > 5)
	ds_list_delete(battle_data, 0);

if (state == "attack") {
	countdown++;

	if (countdown == 28)
		explode();
}

if (state != "attack" && state != "moving") {
	x += sin(global.time * 0.2);
	y += cos(global.time * 0.15);
}
