event_inherited();

with (protective_bullet) {
	scr_spritematch(other);

	if (other.is_stunned || !other.hassword) {
		x = -1000;
		y = other.y;
	} else {
		x = other.x;
		y = other.y;
	}

	image_xscale *= 1.3;
	image_yscale *= 1.3;
	visible = false;
}

if (parried && !is_stunned)
	shake = 2;
