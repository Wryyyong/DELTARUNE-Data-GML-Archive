event_inherited();
depth = 10;
extflag = "";
scale = sign(image_xscale);
image_xscale = 0.25;
image_yscale = 0.25;
wait = 5;
nolerp = false;
colored = false;
_memory = {};
targetscale = 2;
mode = 0;
was_onscreen = false;
silent = false;
obj_index = 1066;
obj_id = -4;
obj_spwnY = y;
flowers = 7 + irandom(2);

for (var i = 0; i <= flowers; i++)
	flower[i] = -4;

activation_type = 0;
obj_id = -4;
var _enemy = instance_place(x, y, obj_flower_enmparent);

if (instance_exists(_enemy) && !variable_instance_exists(id, "skip_enemysetup")) {
	obj_index = _enemy.object_index;

	if (variable_instance_exists(obj_index, "petal_color")) {
		colored = true;
		image_blend = obj_index.petal_color;
	}

	switch (_enemy.sprite_index) {
		default:
			activation_type = 0;
			break;
	}

	_enemy.hit = 0;

	if (activation_type == 0)
		instance_destroy(_enemy);
}
