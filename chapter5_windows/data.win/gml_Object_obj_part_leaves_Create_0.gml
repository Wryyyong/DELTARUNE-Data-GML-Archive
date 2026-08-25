depth = 4000;
ps = part_system_create();
part_system_automatic_draw(ps, false);
ptleaves = part_type_create();
part_type_sprite(ptleaves, 1693, false, false, true);
part_type_speed(ptleaves, 2, 4, 0, 0);
part_type_direction(ptleaves, -40, -90, 0, 0);
part_type_life(ptleaves, 900, 900);
part_type_size(ptleaves, 2, 3, 0, 0);
pemitter = part_emitter_create(ps);
part_emitter_region(ps, pemitter, -50, room_width, -20, -20, 0, 0);
part_emitter_stream(ps, pemitter, ptleaves, -4);

repeat (15)
	part_system_update(ps);
