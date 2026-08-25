if (!appear_condition)
	exit;

var spawner = instance_create(x, y, obj_flower_spawner);
spawner._memory = {};
spawner.image_xscale = image_xscale;
spawner.targetscale = image_xscale;
spawner.scale = sign(image_xscale);
spawner.image_yscale = image_yscale;
spawner.image_angle = image_angle;
spawner.obj_index = object_index;
spawner.activate = activate;
spawner.enemy_wave = enemy_wave;
spawner.enemy_wave_spawn_priority = enemy_wave_spawn_priority;
var array = __vars;

for (var i = 0; i < array_length(array); i++)
	variable_struct_set(spawner._memory, array[i], variable_instance_get(id, array[i]));

instance_destroy();
