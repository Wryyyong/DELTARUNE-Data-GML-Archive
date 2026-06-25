image_xscale = 2.3333333333333335;
image_yscale = 2.3333333333333335;
phase = 0;
life_time = 0;
smoke_time = 0;
pattern_dir = random(360);
surface_effect = surface_create(256, 256);
radius = 129;
heat_alpha = 0.01;
mother = -4;
var _dir = random(360);
var i = 5;

repeat (5) {
	i--;
	lightray_dir[i] = _dir;
	lightray_dist[i] = 0;
	_dir += 72;
}
