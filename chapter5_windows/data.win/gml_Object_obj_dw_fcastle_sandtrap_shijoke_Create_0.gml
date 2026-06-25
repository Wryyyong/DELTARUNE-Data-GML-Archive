w = 120;
h = 100;
ebox = {
	x1: (x + 43) - w,
	x2: x + 43 + w,
	y1: (y + 119) - h,
	y2: y + 119 + h
};
myint = -4;
timer = 0;
con = 0;
shake = 0;
animindex = 0;
fakey = 0;
endfakey = 22;
draw_state = "none";
scarecrow = false;

doshake = function(arg0 = 6) {
	shake = arg0;
};
