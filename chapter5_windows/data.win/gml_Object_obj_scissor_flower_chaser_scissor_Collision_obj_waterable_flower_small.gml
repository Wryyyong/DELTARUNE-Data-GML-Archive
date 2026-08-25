if (global.interact > 0)
	exit;

if (con >= 2)
	exit;

if (is_fox)
	exit;

if (other.con >= 1) {
	if (flower_blend != 0)
		other.image_blend = flower_blend;

	with (other)
		event_user(0);

	if (arena_puzzle_index > 0 && arena_puzzle_index == other.arena_puzzle_index) {
		with (instance_place(x, y, obj_flower_arena_puzzle_manager))
			set_flower_index_cut(other.arena_puzzle_index);
	}
}
