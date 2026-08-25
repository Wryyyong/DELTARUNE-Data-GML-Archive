con = -1;
customcon = 0;
_shiny_marker = scr_marker(x, y, spr_shine_white);

with (_shiny_marker) {
	image_speed = 0.1;
	scr_depth();
}

_readable = instance_create(x - 10, y - 5, obj_readable_room1);

with (_readable)
	extflag = "shiny_trigger";

remove_shine = function() {
	with (_shiny_marker)
		instance_destroy();

	with (_readable)
		instance_destroy();
};

show_convo = function(arg0) {
	if (arg0 != "shiny_trigger")
		exit;

	con = 0;
};
