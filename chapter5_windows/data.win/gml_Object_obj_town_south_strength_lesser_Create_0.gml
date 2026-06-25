_neck_height = 0;
var collider = instance_create(x, y, obj_solidblockLight);

with (collider)
	image_yscale = 2;

var readable = instance_create(x, y + 20, obj_readable_room1);

with (readable)
	extflag = "lesser_bark";

reset = function() {
	scr_lerp_var_instance(id, "_neck_height", _neck_height, 0, 30, 3, "out");
};

stretch = function() {
	scr_lerp_var_instance(id, "_neck_height", 0, 36, 8, 3, "out");
	scr_script_delayed(reset, 30);
};
