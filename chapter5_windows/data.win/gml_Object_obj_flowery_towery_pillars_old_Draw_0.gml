var _mid = camerax() + 320;
var _height = round_to_multiple(height, 2);
var _rot = round_to_multiple(rotation, 2);
var _lightRed = 1578572;
var _darkRed = 854833;
draw_set_color(_lightRed);
var _count = 6;
var _face_col = 255;
var _last_col = 255;
var _right_edge = 0;
var _left_col = 255;

for (var i = 0; i < _count; i++) {
	var _size = 40;
	var _pos = degtorad(scr_loop((rotation * 0.25) + ((180 / _count) * i), 180));
	var _xx = (camerax() + 320) - (cos(_pos) * 450);
	var _pointA = -cos(_pos - 0.7853981633974483) * _size * sqrt(2);
	var _pointB = -cos(_pos - 2.356194490192345) * _size * sqrt(2);
	var _pointC = -cos(_pos + 2.356194490192345) * _size * sqrt(2);
	var _pointD = -cos(_pos + 0.7853981633974483) * _size * sqrt(2);
	draw_set_color(c_black);
	draw_rectangle((_xx + min(_pointA, _pointB)) - 2, cameray(), _xx + max(_pointC, _pointD) + 2, cameray() + 480, false);
	_face_col = merge_color(_darkRed, _lightRed, sin(_pos));
	draw_set_color(_face_col);
	draw_rectangle(_xx + _pointA, cameray(), _xx + _pointD, cameray() + 480, false);
	_face_col = merge_color(_lightRed, _darkRed, sin(_pos));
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
