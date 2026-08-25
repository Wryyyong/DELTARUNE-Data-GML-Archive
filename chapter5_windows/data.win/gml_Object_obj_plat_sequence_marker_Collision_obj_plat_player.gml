if (!i_ex(obj_plat_marker_sequence_manager))
	instance_destroy();

with (obj_plat_marker_sequence_manager)
	advance(other.sequence_name, other.sequence_index);
