active = false;
moveAmount = 10;
holdDelayMax = 3;
holdDelay = 0;
pieceColours = [c_orange, c_green, c_purple, c_yellow, c_aqua];
image_speed = 0;
troublePiece = 0;
myPiece = instance_create_depth(obj_shapepuzzle.x, obj_shapepuzzle.y, depth, obj_shapepuzzlepiece);
myPind = -1;
depth = 999990;
var _count = instance_number(obj_shapepuzzlepiece);
icon_color = pieceColours[_count - 1];
mybuffer = 0;
pSurf = -4;
psi = {};

with (myPiece) {
	depth = 999900;
	sprite_index = obj_shapepuzzle.sprite_index;
	_count = instance_number(obj_shapepuzzlepiece);
	image_index = 1 + _count;
	image_blend = other.pieceColours[_count - 1];
	image_xscale = 2;
	image_yscale = 2;
	var offset = 0;

	if (_count == 1)
		offset = 120;

	if (_count == 2)
		offset = -120;

	if (_count == 3)
		offset = 60;

	if (_count == 4)
		offset = -60;

	x = obj_shapepuzzle.x + offset;

	if (_count == 1)
		offset = 40;

	if (_count == 2)
		offset = -20;

	if (_count == 3)
		offset = -20;

	if (_count == 4)
		offset = -40;

	y = obj_shapepuzzle.y + offset;
	var _loopcount = [2, 3, 3, 1];

	repeat (_loopcount[_count - 1]) {
		image_angle -= 90;
		x += lengthdir_x(sprite_width, image_angle + 90);
		y += lengthdir_y(sprite_width, image_angle + 90);
	}

	var loc = findspriteinfo(sprite_index, "LIGHTPIECES", undefined, undefined, undefined, _count + 1);

	if (variable_struct_exists(loc, "x")) {
		x = loc.x;
		var xcorrect = obj_shapepuzzle.x % 20;
		x = (round(x / 20) * 20) + xcorrect;
		y = loc.y;
		var ycorrect = obj_shapepuzzle.y % 20;
		y = (round(y / 20) * 20) + ycorrect;
		image_angle = loc.image_angle;
		image_blend = loc.image_blend;
		other.pieceColours[_count - 1] = loc.image_blend;
		other.icon_color = loc.image_blend;
	}

	other.myPind = _count;
}
