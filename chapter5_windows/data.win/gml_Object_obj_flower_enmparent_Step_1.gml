event_inherited();
can_attack = !instance_exists(obj_cutscene_master);
var _al = array_length(__plat_acts);

for (var i = 0; i < _al; i++) {
	if (instance_exists(__plat_acts[i]))
		__plat_acts[i].protected = protected;
}
