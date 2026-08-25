depth = 4000;
ps = part_system_create();
part_system_automatic_draw(ps, false);
ptconfetti = part_type_create();
part_type_sprite(ptconfetti, 3555, true, false, true);
part_type_speed(ptconfetti, 1, 2, 0, 0);
part_type_direction(ptconfetti, -45, -90, 0, 0.1);
part_type_life(ptconfetti, 50, 350);
part_type_alpha3(ptconfetti, 1, 1, 0);
part_type_size(ptconfetti, 1, 1.5, 0, 0);
pemitter = part_emitter_create(ps);
part_emitter_region(ps, pemitter, 0, room_width, -30, -15, 0, 0);
part_emitter_stream(ps, pemitter, ptconfetti, 1);

repeat (60)
	part_system_update(ps);
