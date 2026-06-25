_queen_sprite = 454;
_queen_anim = 0;
_queen_index = 0;
_duck_sprite = 6723;
_is_open = false;

open = function() {
	_is_open = true;
};

set_queen_sprite = function(arg0, arg1) {
	_queen_sprite = arg0;
	_queen_anim = arg1;
};

close = function() {
	_is_open = false;
};

reset = function() {
	_queen_sprite = 454;
	_queen_anim = 0;
};
