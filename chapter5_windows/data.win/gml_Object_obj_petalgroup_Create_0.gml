group = [];
var _ypos = (group_size / 2) * -20;

repeat (group_size) {
	array_push(group, [60 + random(20), _ypos]);
	_ypos += 20;
}

image_xscale = 2;
image_yscale = 2;
