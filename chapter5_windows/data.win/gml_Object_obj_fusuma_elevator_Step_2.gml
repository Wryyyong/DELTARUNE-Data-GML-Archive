for (var i = 0; i < array_length(objects_in_elevator); i++) {
	var o = objects_in_elevator[i];
	o.x = x + o.__elevator_offset_x;
	o.y = y + o.__elevator_offset_y;
	o.depth = depth - 1;
}
