enum e__VW {
	XView,
	YView,
	WView,
	HView,
	Angle,
	HBorder,
	VBorder,
	HSpeed,
	VSpeed,
	Object,
	Visible,
	XPort,
	YPort,
	WPort,
	HPort,
	Camera,
	SurfaceID
}

if (init == 0) {
	init = 1;

	if (fadeplease == 1) {
		tile_layer_amount = 777777;
		alpha_changed = 0;
		tile_fade = 1;
		tilearray = tile_get_ids_at_depth(tile_layer_amount);

		for (var i = 0; i < array_length_1d(tilearray); i++)
			tile_set_alpha(tilearray[i], 0);
	}
}

var target = 1198;

if (!i_ex(obj_mainchara))
	target = 1660;

if (!i_ex(target))
	exit;

cur_alpha = battlealpha;

if (autobattle == 1) {
	if (instance_exists(obj_overworldbulletparent))
		target.battlemode = 1;
	else
		target.battlemode = 0;
}

var should_fade = true;

with (obj_mainchara) {
	if (holding_item != -4)
		should_fade = false;
}

if (target.battlemode == 1 && should_fade) {
	if (battlealpha < 0.5)
		battlealpha += 0.04;
} else if (battlealpha > 0) {
	battlealpha -= 0.04;
}

if (tile_fade == 1) {
	if (cur_alpha != battlealpha) {
		for (var i = 0; i < array_length_1d(tilearray); i++)
			tile_set_alpha(tilearray[i], battlealpha * 2);
	}
}

draw_set_alpha(battlealpha);
draw_set_color(c_black);
draw_rectangle(__view_get(e__VW.XView, 0) - 100, __view_get(e__VW.YView, 0) - 100, __view_get(e__VW.XView, 0) + 740, __view_get(e__VW.YView, 0) + 540, false);
draw_set_alpha(1);

if (instance_exists(obj_caterpillarchara)) {
	obj_caterpillarchara.image_blend = merge_color(c_white, c_black, battlealpha);

	if (battlealpha <= 0)
		obj_caterpillarchara.image_blend = c_white;
}

with (obj_caterpillar_dash) {
	image_blend = merge_color(c_white, c_black, other.battlealpha);

	if (other.battlealpha <= 0)
		image_blend = c_white;
}
