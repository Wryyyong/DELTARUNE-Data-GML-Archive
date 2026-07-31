depth = 1000500;
ps = part_system_create();
ptleaves = [];
part_system_automatic_draw(ps, false);
var sprites = [4980, 6998, 586];
pemitter = part_emitter_create(ps);
part_emitter_region(ps, pemitter, -50, room_width + 100, -20, -20, 0, 0);

for (var i = 0; i < 3; i++) {
	ptleaves[i] = part_type_create();
	part_type_sprite(ptleaves[i], sprites[i], true, false, true);
	part_type_speed(ptleaves[i], 4, 4, 0, 0);
	part_type_direction(ptleaves[i], -165, -135, 0, 0);
	part_type_life(ptleaves[i], 900, 900);
	part_type_size(ptleaves[i], 2, 2, 0, 0);
	part_emitter_stream(ps, pemitter, ptleaves[i], -4);
}

repeat (15)
	part_system_update(ps);
