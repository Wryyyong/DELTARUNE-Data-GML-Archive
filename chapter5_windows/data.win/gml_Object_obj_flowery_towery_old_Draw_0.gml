var _mid = camerax() + 320;
var _height = round_to_multiple(height, 2);
var _rot = round_to_multiple(rotation, 2);
draw_set_color(#BB0000);
var _count = 6;
var _face_col = 255;
var _last_col = 255;
var _right_edge = 0;
var _left_col = 255;

for (i = 0; i < _count; i++) {
	_size = 40;
	var _pos = degtorad(scr_loop((rotation * 0.25) + ((180 / _count) * i), 180));
	var _xx = (camerax() + 320) - (cos(_pos) * 450);
	draw_set_color(#880000);
	var _pointA = -cos(_pos - 0.7853981633974483) * _size * sqrt(2);
	var _pointB = -cos(_pos - 2.356194490192345) * _size * sqrt(2);
	var _pointC = -cos(_pos + 2.356194490192345) * _size * sqrt(2);
	var _pointD = -cos(_pos + 0.7853981633974483) * _size * sqrt(2);
	draw_set_color(c_black);
	draw_rectangle((_xx + min(_pointA, _pointB)) - 2, cameray(), _xx + max(_pointC, _pointD) + 2, cameray() + 480, false);
	_face_col = merge_color(#660022, #CC0000, sin(_pos));
	draw_set_color(_face_col);
	draw_rectangle(_xx + _pointA, cameray(), _xx + _pointD, cameray() + 480, false);
	draw_set_color(#BB0000);
	_face_col = merge_color(#CC0000, #660022, sin(_pos));
	draw_set_color(_face_col);
	draw_rectangle(_xx + _pointB, cameray(), _xx + _pointC, cameray() + 480, false);
	var _left_edge = _xx + min(_pointA, _pointB);
	_right_edge = _xx + max(_pointC, _pointD);
	draw_sprite_stretched_ext(spr_whitegradientdown_center, 0, _left_edge, cameray() + 400, (_right_edge - _left_edge) + 2, 80, #220011, 1);
	draw_set_color(c_black);
	draw_set_alpha(sin(_pos) * 0.5);
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_alpha(1);
}

draw_set_color(c_black);
draw_rectangle((camerax() + 320) - (width / 2) - 2, cameray(), camerax() + 320 + (width / 2) + 2, cameray() + 480, false);
draw_set_color(c_green);
draw_rectangle((camerax() + 320) - (width / 2), cameray(), camerax() + 320 + (width / 2), cameray() + 480, false);
draw_set_color(#004400);

for (i = 0; i < 560; i += 80) {
	var _yy = (cameray() - 40) + (height % 80) + i;
	draw_rectangle(_mid - (width / 2), _yy, _mid + (width / 2), _yy + 40, false);
}

draw_set_color(#008800);
var _size = 18;
_count = -1;
var i = 0;

for (; i < 360; i += (_size * 2)) {
	_count++;
	var _pos1 = degtorad((rotation + ((i * _size) / 2) + (_size / 2)) % 360);
	var _pos2 = degtorad(((rotation + ((i * _size) / 2)) - (_size / 2)) % 360);
	var _x1 = _mid + ((cos(_pos1) * width) / 2);
	var _x2 = _mid + ((cos(_pos2) * width) / 2);

	if (sin(_pos1) < 0 && sin(_pos2) < 0)
		continue;
	else if (sin(_pos1) < 0)
		_x1 = _mid - (width / 2);
	else if (sin(_pos2) < 0)
		_x2 = _mid + (width / 2);

	draw_rectangle(_x1, cameray(), _x2, cameray() + 480, false);
	draw_set_alpha(1);
	draw_set_color(#00BB00);
}

draw_set_blend_mode(bm_subtract);
var _left = _mid - (width / 2);
var _right = _mid + (width / 2);
draw_rectangle_color(_left, cameray(), _left + 40, cameray() + 480, c_gray, c_black, c_black, c_gray, false);
draw_rectangle_color(_right - 40, cameray(), _right, cameray() + 480, c_black, c_gray, c_gray, c_black, false);
draw_set_blend_mode(bm_normal);
