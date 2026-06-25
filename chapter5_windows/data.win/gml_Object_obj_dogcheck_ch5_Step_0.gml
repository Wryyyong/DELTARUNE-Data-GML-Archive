if (scr_debug()) {
	if (sunkus_kb_check_pressed(ord("R")))
		room_restart();
}

_head_siner += 0.06;
_head_sprite.image_angle = sin(_head_siner) * 6;
