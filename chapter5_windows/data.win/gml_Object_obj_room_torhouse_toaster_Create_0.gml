_sprite = scr_marker(316, 90, spr_torhouse_toaster);

with (_sprite) {
	image_alpha = 0;
	scr_depth();
}

_is_active = false;
_siner = 0;

turn_on = function() {
	_is_active = true;
};

turn_off = function() {
	_is_active = false;
};
