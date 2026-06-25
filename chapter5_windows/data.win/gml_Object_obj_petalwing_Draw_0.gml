if (in_use && instance_exists(obj_plat_player)) {
	x = obj_plat_player.x;
	y = obj_plat_player.y;
	var _max = timermax;
	var _color = make_color_rgb(255, 255 * ((_max - timer) / _max), 128 * (timer / _max));
	var _meter_radius = 48;
	var _meter_thickness = 4;

	if (unequip > 0)
		draw_circular_bar(x, y, unequip, unequipmax, 255, _meter_radius - (_meter_thickness * 2), 1, _meter_thickness);
} else {
	instance_destroy();
}
