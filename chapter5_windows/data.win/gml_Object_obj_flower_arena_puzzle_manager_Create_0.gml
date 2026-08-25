total_cleared = 0;
cleared_indices = [];

for (var i = 0; i < flower_count; i++)
	cleared_indices[i] = false;

reset_puzzle_values = function() {
	for (var i = 0; i < flower_count; i++)
		cleared_indices[i] = false;

	total_cleared = 0;
};

set_flower_index_cut = function(arg0) {
	if (cleared_indices[arg0 - 1])
		exit;

	with (obj_waterable_flower_small) {
		if (place_meeting(x, y, other)) {
			if (arena_puzzle_index == arg0 && con == 1)
				con = 0;
		}
	}

	cleared_indices[arg0 - 1] = true;
	total_cleared++;

	if (total_cleared == flower_count) {
		snd_play(snd_won);
		global.flag[clearflag] = 1;

		with (obj_waterable_flower_small) {
			if (place_meeting(x, y, other))
				water(true);
		}

		with (obj_starwalker_offswitch) {
			if (place_meeting(x, y, other))
				instance_destroy();
		}
	} else {
		snd_play(snd_coin);
	}
};
