part_emitter_destroy_all(ps);
part_system_destroy(ps);

for (var i = 0; i < 3; i++)
	part_type_destroy(ptleaves[i]);
