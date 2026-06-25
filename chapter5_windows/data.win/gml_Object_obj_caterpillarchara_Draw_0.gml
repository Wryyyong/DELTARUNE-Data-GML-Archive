draw_self();
var noshadow = false;

with (obj_platswap) {
	if (mode == 1)
		noshadow = true;
}

if (!noshadow)
	scr_selfshadow();
