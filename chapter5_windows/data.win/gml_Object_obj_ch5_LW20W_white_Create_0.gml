depth = -3000;
_parent = -4;
_opacity = 0;
_opacity_target = 0;
_finished = false;

init = function(arg0) {
	_parent = arg0;
};

proceed = function() {
	_opacity_target += 0.2;
};

proceed_final = function() {
	_opacity_target = 1;
};
