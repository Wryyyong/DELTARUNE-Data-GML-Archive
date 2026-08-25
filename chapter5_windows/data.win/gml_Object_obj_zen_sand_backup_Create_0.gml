sand_surface = -4;
init = false;
surface_init = false;
kr_step = 0;
su_step = 0;
ra_step = 0;
kr_prints = [7980, 5919, 3747, 3369];
su_prints = [4657, 6012, 2611, 5203];
ra_prints = [5981, 5692, 4419, 8173];
printcount = 0;
b_step = [];
bottom = 0;
right = 0;
sand_layer = layer_get_id(sand_layer);
noprint_zones = [];

create_print = function(arg0, arg1, arg2, arg3, arg4 = true, arg5 = 0) {
	printcount++;

	if ((arg0 + 5) < x || (arg1 + 5) < y || (arg0 - 5) > (x + sprite_width) || (arg1 - 5) > (y + sprite_height))
		exit;

	var _outline = 10267098;
	var _printA = 9082309;
	var _printB = 8555703;
	var _dark = 8819136;
	var _temp = merge_color(#C09186, c_black, 0.5);
	var _xx = round((arg0 - x) / 2);
	var _yy = round((arg1 - y) / 2);
	gpu_set_colorwriteenable(false, false, false, true);
	draw_sprite_ext(arg2, ((arg3 - 1) / 2) + 2, _xx, _yy, 1, 1, 0, _outline, 1);
	gpu_set_colorwriteenable(true, true, true, true);
	draw_sprite_ext(arg2, (arg3 - 1) / 2, _xx, _yy - 1, 1, 1, 0, _dark, 1);
	draw_sprite_ext(arg2, (arg3 - 1) / 2, _xx, _yy, 1, 1, 0, choose(_printA, _printB), 1);

	if (arg4) {
		with (instance_create((_xx * 2) + x, (_yy * 2) + y, obj_footprint)) {
			sprite_index = arg2;
			image_index = (arg3 - 1) / 2;
			image_speed = 0;
			lifetime = 30;
			image_blend = _temp;
			image_alpha = 0.5;
			fadetime = 20 / image_alpha;
			image_xscale = 2;
			image_yscale = 2;
			depth = other.depth - 10;
		}
	}

	repeat (irandom(3)) {
		var _particle = choose(9740238, 10793958);
		draw_sprite_ext(spr_whitepixel, 0, _xx + irandom_range(-8, 8), _yy + irandom_range(-5, 5), 1, 1, 0, #E6B3A4, 1);
	}
};
