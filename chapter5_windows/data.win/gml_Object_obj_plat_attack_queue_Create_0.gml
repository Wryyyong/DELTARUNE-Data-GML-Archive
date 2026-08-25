enemies = [];
init = false;
solo = false;
enemy_wave = -4;
enemy_count = 0;
con = 0;

enemy_defeat = function(arg0) {
	array_delete(enemies, arg0, 1);
	var _count = array_length(enemies);
	var i;

	for (i = arg0; i < _count; i++)
		enemies[i].group_id = i;

	if (_count == 0)
		enemies[i].standby = false;
};
