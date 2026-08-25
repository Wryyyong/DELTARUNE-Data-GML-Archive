flowers = [];
init = 0;
clear_bit = min(clear_bit, 30);
list = ds_list_create();
watered_flowers = 0;

update = function() {
	var total_flowers = ds_list_size(list);
	watered_flowers++;

	if ((watered_flowers / total_flowers) >= clear_requirement_percent) {
		if (autofill_all) {
			for (var i = 0; i < ds_list_size(list); i++) {
				var fl = ds_list_find_value(list, i);

				if (fl.con == 0)
					fl.con = 1;
			}
		}

		if (clear_flag > 0) {
			if (clear_bit == -1)
				global.flag[clear_flag] = 1;
			else
				global.flag[clear_flag] = scr_set_bitmask_value(global.flag[clear_flag], clear_bit, 1);

			if (clearsound != -4)
				snd_play(clearsound);
		}
	}
};
