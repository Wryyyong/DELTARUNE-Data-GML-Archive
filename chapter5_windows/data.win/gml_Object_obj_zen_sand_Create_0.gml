sand_surface = -4;
sand_buffer = -4;
use_buffer = true;
init = false;
surface_init = false;
kr_step = 0;
su_step = 0;
ra_step = 0;
kr_prints = [7981, 5920, 3748, 3370];
su_prints = [4658, 6013, 2611, 5204];
ra_prints = [5982, 5693, 4420, 8174];
printcount = 0;
b_step = [];
update = false;
prints = [];
bottom = 0;
right = 0;
outline = 10267098;
printCol[0] = 9082309;
printCol[1] = 8555703;
dark[0] = 8819136;
dark[1] = 8819136;
tempCol = 7437742;
sand_layer = layer_get_id(sand_layer);
temp_only = false;
noprint_zones = [];

if (room == room_dw_fcastle_shinobeetle_encounter || room == room_dw_fcastle_foyer || room == room_dw_fcastle_sandtrap || room == room_dw_fcastle_zenlooker) {
	outline = 11844322;
	printCol[0] = 10857945;
	printCol[1] = 9936847;
	dark[0] = 10134222;
	dark[1] = 9871049;
}

if (room == room_dw_fcastle_zenlooker) {
	printCol[0] = 9082309;
	printCol[1] = 8555703;
}

create_print = function(arg0, arg1, arg2, arg3, arg4 = 0, arg5 = false, arg6 = -1) {
	if ((arg0 + 5) < x || (arg1 + 5) < y || (arg0 - 5) > (x + sprite_width) || (arg1 - 5) > (y + sprite_height))
		exit;

	printcount++;
	var _temp = merge_color(#C09186, c_black, 0.5);
	var _xx = round((arg0 - x) / 2);
	var _yy = round((arg1 - y) / 2);

	if (arg6 < 0)
		arg6 = irandom(1);

	gpu_set_colorwriteenable(false, false, false, true);
	draw_sprite_ext(arg2, ((arg3 - 1) / 2) + 2, _xx, _yy, 1, 1, 0, outline, 1);
	gpu_set_colorwriteenable(true, true, true, true);
	draw_sprite_ext(arg2, (arg3 - 1) / 2, _xx, _yy - 1, 1, 1, 0, dark[arg6], 1);
	draw_sprite_ext(arg2, (arg3 - 1) / 2, _xx, _yy, 1, 1, 0, outline, 1);
	draw_sprite_ext(arg2, (arg3 - 1) / 2, _xx, _yy, 1, 1, 0, printCol[arg6], 0.5);

	if (arg5) {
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
		var _particle = choose(printCol[0], printCol[1]);

		if (arg4 == 0)
			_yy += 2;
		else if (arg4 == 1)
			_xx += 4;
		else if (arg4 == 2)
			_yy -= 2;
		else
			_xx -= 4;

		draw_sprite_ext(spr_whitepixel, 0, _xx + irandom_range(-8, 8), _yy + irandom_range(-5, 5), 1, 1, 0, _particle, 1);
	}
};
