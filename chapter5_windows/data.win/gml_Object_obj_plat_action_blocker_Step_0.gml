var i = array_length(overlapping_acts) - 1;

while (i >= 0) {
	if (!place_meeting(x, y, overlapping_acts[i].id)) {
		overlapping_acts[i].blocked = false;
		array_delete(overlapping_acts, i, 1);
	}

	i--;
}
