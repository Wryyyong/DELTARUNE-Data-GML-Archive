with (obj_pinknode) {
	if (id != other.id) {
		var i = 0;

		repeat (4) {
			if (!instance_exists(other.child[i]) && child[(i + 2) % 4] == other.id) {
				other.draw_connection[i] = false;
				other.child[i] = id;
				break;
			}

			i++;
		}
	}
}
