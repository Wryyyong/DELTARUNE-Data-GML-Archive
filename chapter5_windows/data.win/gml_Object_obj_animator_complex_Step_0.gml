target.sprite_index = sprite;
target.image_index = start_frame + index;

if (++frameprogress > timings_array[index]) {
	frameprogress = 0;
	index++;
	show_debug_message_concat(index);

	if (index >= array_length(timings_array))
		instance_destroy();
}
