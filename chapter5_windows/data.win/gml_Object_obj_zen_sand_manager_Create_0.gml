sand_surface = -4;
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
new_prints = [];
queued_prints = 0;
failed_prints = 0;
bottom = 0;
right = 0;
outline = 10267098;
printCol[0] = 9082309;
printCol[1] = 8555703;
dark[0] = 8819136;
dark[1] = 8819136;
tempCol = 7437742;
permanent = room == room_dw_fcastle_zenlooker;

if (!permanent) {
	with (obj_zen_sand)
		temp_only = true;
} else {
	with (obj_zen_sand)
		temp_only = false;
}

if (room == room_dw_fcastle_shinobeetle_encounter || room == room_dw_fcastle_foyer || room == room_dw_fcastle_sandtrap || room == room_dw_fcastle_zenlooker) {
	outline = 11844322;
	printCol[0] = 10857945;
	printCol[1] = 9936847;
	dark[0] = 10134222;
	dark[1] = 9871049;
}

noprint_zones = [];

create_print = function(arg0, arg1, arg2, arg3, arg4 = 0, arg5 = true) {
	printcount++;

	with (obj_no_footprint_zone) {
		if ((arg0 - 5) > x && (arg1 - 5) > y && (arg0 + 5) < (x + sprite_width) && (arg1 + 5) < (y + sprite_height))
			exit;
	}

	var _outline = outline;
	var _printA = printCol[0];
	var _printB = printCol[1];
	var _dark = dark[irandom(1)];
	var _temp = 7437742;
	var _newPrint = {
		x: arg0,
		y: arg1,
		foot: arg2,
		step: arg3,
		direction: arg4,
		print: irandom(1)
	};
	var _failed_prints = 0;
	var _do_temp = false;

	with (obj_zen_sand) {
		if ((arg0 + 5) < x || (arg1 + 5) < y || (arg0 - 5) > (x + sprite_width) || (arg1 - 5) > (y + sprite_height)) {
			continue;
		} else {
			_do_temp = true;

			if (other.permanent) {
				update = true;
				array_push(prints, _newPrint);
			}
		}
	}

	if (arg5 && _do_temp) {
		var _xx = round(arg0 / 2);
		var _yy = round(arg1 / 2);

		if (!permanent) {
			with (instance_create(_xx * 2, _yy * 2, obj_footprint)) {
				sprite_index = arg2;
				image_index = ((arg3 - 1) / 2) + 2;
				image_speed = 0;
				lifetime = 60;
				image_blend = _outline;
				image_alpha = 1;
				fadetime = 20 / image_alpha;
				image_xscale = 2;
				image_yscale = 2;
				depth = other.depth - 105;
				visible = false;
			}
		}

		with (instance_create(_xx * 2, _yy * 2, obj_footprint)) {
			sprite_index = arg2;
			image_index = (arg3 - 1) / 2;
			image_speed = 0;
			lifetime = 60;
			image_blend = _temp;
			image_alpha = 0.5;
			fadetime = 20 / image_alpha;
			image_xscale = 2;
			image_yscale = 2;
			depth = other.depth - 110;

			if (!other.permanent) {
				image_alpha = 1;
				image_blend = choose(#C5958A, #B78C82);
				fancy = true;
				dark_col = 8819136;
				fade_col = _temp;
				outline_col = _outline;
				visible = false;
			}
		}
	}
};
