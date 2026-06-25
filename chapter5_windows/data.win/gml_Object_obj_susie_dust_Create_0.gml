_target = -4;
_pause_sync = false;
image_speed = 0;

stick_to = function(arg0, arg1) {
	_target = arg0;
	scr_stickto(arg0, arg1);
};

pause_sync = function() {
	_pause_sync = true;
};
