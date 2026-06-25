ds_list_destroy(ds_bullet_list);
surface_free(surface_effect);
surface_free(surface_box);

switch (mode) {
	case 6:
		if (made == 1) {
			ds_list_destroy(maze_destination);
			var i = 0;

			repeat (3) {
				ds_list_destroy(maze_distance[i]);
				ds_list_destroy(maze_direction[i]);
				i++;
			}
		}

		break;

	case 7:
		if (made == 1)
			ds_list_destroy(pattern_list);

		break;
}
