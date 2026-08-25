if (!init) {
	init = true;

	with (obj_enemy_wave) {
		if (extflag == other.enemy_wave)
			enemy_wave = id;

		break;
	}
}

if (enemy_wave.con < 1)
	exit;

if (enemy_wave.con == 1 && con != 1)
	con = 1;

if (enemy_wave.con >= 2)
	instance_destroy();

var enemy_count = instance_number(obj_plat_enm_aqua_sword);
var entity_count = enemy_count + instance_number(obj_flower_respwn) + instance_number(obj_flower_spawner);

if (entity_count > 1) {
	with (obj_plat_enm_aqua_sword)
		standby = true;
} else {
	with (obj_plat_enm_aqua_sword)
		standby = false;

	exit;
}

if (enemy_count == entity_count)
	var _ready = false;
