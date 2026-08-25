event_inherited();

if (con == 1) {
	depth = 20000;
} else if (con == 100) {
	scr_depth(self, anchor_y - y - 40);
} else if (held) {
	with (obj_mainchara)
		other.depth = depth - 1;
} else {
	scr_depth(self, -40);
}
