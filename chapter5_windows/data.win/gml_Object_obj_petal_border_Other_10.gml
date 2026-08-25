scr_doom(id, wait);
scr_lerpvar("letterbox_h", letterbox_h, letterbox_hmin, wait, 3, "out");
var _petals = petals;
var _spacing = spacing;

for (var i = 0; i < _petals; i++) {
	if (instance_exists(petal[i])) {
		with (petal[i]) {
			scr_lerpvar("image_alpha", image_alpha, 0, other.wait, "inout");
			scr_lerpvar("yspace", yspace, -yspace, other.wait, 3, "out");
			scr_doom(id, other.wait);
		}
	}
}
