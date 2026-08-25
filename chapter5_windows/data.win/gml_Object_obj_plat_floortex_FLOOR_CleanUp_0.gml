if (surface_exists(surf))
	surface_free(surf);

if (surface_exists(front_surf))
	surface_free(front_surf);

if (surface_exists(back_surf))
	surface_free(back_surf);

for (var i = 0; i < array_length(strips); i++) {
	with (strips[i])
		instance_destroy();
}

if (is_generated) {
	show_debug_message_concat(string(has_front));
	show_debug_message_concat(string(has_main));
	show_debug_message_concat(string(has_back));

	for (var i = 0; i < frames; i++) {
		if (sprite_exists(front_sprite[i]) && i >= has_front)
			sprite_delete(front_sprite[i]);

		if (sprite_exists(sprite[i]) && i >= has_main)
			sprite_delete(sprite[i]);

		if (sprite_exists(back_sprite[i]) && i >= has_back)
			sprite_delete(back_sprite[i]);
	}
}
