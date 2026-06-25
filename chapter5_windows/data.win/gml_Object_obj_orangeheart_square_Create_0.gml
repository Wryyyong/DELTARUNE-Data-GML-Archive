box_width = 70;
box_height = 60;
booster = true;
stopper = true;
does_knives = true;
timer_active = false;
timer = 0;
bbox = {
	x1: -box_width,
	x2: box_width,
	y1: -box_height,
	y2: box_height
};
depth = obj_growtangle.depth - 1;
splash_index = 7;
splash_index_in = 7;
splash_y = y;
individuality = irandom(100);

recalculate_box = function() {
	bbox = {
		x1: -box_width,
		x2: box_width,
		y1: -box_height,
		y2: box_height
	};
};
