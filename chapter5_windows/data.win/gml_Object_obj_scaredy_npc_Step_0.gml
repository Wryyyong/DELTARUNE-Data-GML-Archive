if (con == 0) {
	with (obj_mainchara) {
		var absx = abs(x - other.x);
		var absy = abs(y - other.y);

		if (absx < 120 && absy < absx) {
			other.con = 1;
			other.danger_dir = -sign(x - other.x) + 1;
		} else if (absy < 120 && absx < absy) {
			other.con = 1;
			other.danger_dir = sign(y - other.y) + 2;
		}
	}
}

if (con == 1) {
	var valid_dir = [];

	if (!place_meeting(x - 100, y, obj_solidblocksized) && danger_dir != 2)
		array_push(valid_dir, 2);

	if (!place_meeting(x + 100, y, obj_solidblocksized) && danger_dir != 0)
		array_push(valid_dir, 0);

	if (!place_meeting(x, y - 100, obj_solidblocksized) && danger_dir != 1)
		array_push(valid_dir, 1);

	if (!place_meeting(x, y + 100, obj_solidblocksized) && danger_dir != 3)
		array_push(valid_dir, 3);

	var best = -1;
	var targetdir = -1;

	while (targetdir == -1 && array_length(valid_dir) > 0) {
		var ii = -1;

		for (var i = 0; i < array_length(valid_dir); i++) {
			if (((valid_dir[i] + 2) % 4) == danger_dir) {
				targetdir = valid_dir[i];
				ii = i;
				break;
			}
		}

		if (targetdir == -1) {
			ii = random_range(0, floor(array_length(valid_dir) - 0.01));
			targetdir = valid_dir[ii];
		}

		if (best == -1)
			best = targetdir;

		array_delete(valid_dir, ii, 1);

		if (targetdir == 0 && place_meeting(x + 240, y, obj_scaredy_npc))
			targetdir = -1;

		if (targetdir == 1 && place_meeting(x, y - 240, obj_scaredy_npc))
			targetdir = -1;

		if (targetdir == 2 && place_meeting(x - 240, y, obj_scaredy_npc))
			targetdir = -1;

		if (targetdir == 3 && place_meeting(x, y + 240, obj_scaredy_npc))
			targetdir = -1;

		if (array_length(valid_dir) == 0)
			targetdir = best;
	}

	scr_debug_print(string(danger_dir));
	scr_debug_print(string(valid_dir));
	scr_debug_print(string(targetdir));
	direction = 90 * targetdir;
	speed = 8;
	scr_delay_var("speed", 0, 30);
	scr_delay_var("con", 0, 30);
	con = 2;
}

if (direction == 0)
	sprite_index = rsprite;

if (direction == 90)
	sprite_index = usprite;

if (direction == 180)
	sprite_index = lsprite;

if (direction == 270)
	sprite_index = dsprite;
