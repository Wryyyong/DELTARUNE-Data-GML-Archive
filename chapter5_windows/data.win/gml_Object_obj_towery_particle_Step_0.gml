var _xoff = (xoffset * image_xscale) / 2;
var _yoff = (yoffset * image_yscale) / 2;
var _tower = 919;
var _tower_loop = abs(height_speed) * 72;
var _frotation = rotation + _tower.rotation;
var _xx = (sin(degtorad(_frotation)) * radius) + _tower.x;
var _yy = 0;

if (!climb && room == room_dw_fcastle_flowerclimb) {
	ystart = camera_get_view_y(view_camera[0]) - 20;
	climb = true;
}

if (climb)
	_yy = ystart + height;
else if (simple)
	_yy = height + _tower.height;
else
	_yy = scr_loop_ext(height + _tower.height, -_tower_loop, _tower_loop) + (sin(riser * 0.1) * 6) + cameray() + 240;

var _zz = (cos(degtorad(_frotation)) * 30) + 100;
var _sec = merge_color(secondary_color, obj_flowery_towery.towerCol, 0.75);
var _prim = merge_color(base_color, obj_flowery_towery.brightness, 0.25);
image_blend = merge_color(_sec, _prim, (-cos(degtorad(_frotation)) + 1) / 2);

if (!init) {
	visible = true;
	spin = (velocity * 360) / ((2 * pi) * radius);
	init = true;
	image_index = irandom(image_number - 1);
}

depth = _tower.depth - 100;
var _dur = 120;
var _zoff = 0.5;
rotation -= spin;
height += height_speed;

if (!simple)
	image_speed = spin / 8;

var _pos3 = scr_perspective_scale_ext(_xx, _yy, _zz, _tower.x, obj_flowery_towery.camy + 240);
var _scale = _pos3.z * scale;
_scale = round_to_multiple(_scale, 0.05) - _zoff;
image_xscale = _scale;
image_yscale = _scale;
x = _pos3.x;
y = _pos3.y;
depth = obj_flowery_towery.depth + ((1 - _pos3.z) * 50);

if (climb && depth < obj_flowery_towery.depth)
	depth = 30000 + ((1 - _pos3.z) * 100);

riser++;
lifetime--;

if (lifetime <= 0) {
	image_alpha -= 0.1;

	if (image_alpha <= 0)
		instance_destroy();
} else if (image_alpha < 1) {
	image_alpha += 0.1;
}

if (climb && y > (obj_flowery_towery.camylast + 520))
	instance_destroy();
