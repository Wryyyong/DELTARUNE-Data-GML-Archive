margin = 0;
alph = 0;
alphmod = 0;
verticallerp = 0;
leftlerp = 0;
rightlerp = 0;
blocks = [];
image_blend = c_lime;
targetmode_lerp = 0;

appear = function() {
	scr_lerpvar("alph", 0, 1, 30, 3, "out");
	scr_lerpvar("margin", 0, 20, 30, 3, "out");
	blocks[0] = instance_create(0, 0, obj_plat_block);
	blocks[1] = instance_create(0, 0, obj_plat_block);
	blocks[2] = instance_create(0, 0, obj_plat_block);
	blocks[3] = instance_create(0, 0, obj_plat_block);

	for (var i = 0; i < array_length(blocks); i++) {
		with (blocks[i]) {
			visible = 0;
			is_barrier = true;
		}
	}
};

disappear = function() {
	scr_lerpvar("alph", 1, 0, 30, 3, "in");
	scr_lerpvar("margin", 20, 0, 30, 3, "in");
	scr_doom(self, 30);
};

toggle_vertical = function(arg0) {
	scr_lerpvar("verticallerp", verticallerp, arg0, 20, 3, "inout");
};

toggle_left = function() {
	leftlerp = !leftlerp;
};

toggle_right = function() {
	rightlerp = !rightlerp;
};

depth = 1605;
