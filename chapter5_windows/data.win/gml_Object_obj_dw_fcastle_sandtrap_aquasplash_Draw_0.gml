if (!surface_exists(surf))
	surf = surface_create(w, h);

siner++;
var floatamt = cos(siner / 30) * 2;
surface_set_target(surf);
draw_clear_alpha(c_white, 0);
var _x = scr_even(10 + (sin(siner / 15) * 8));
var _y = scr_even(36 + floatamt);
image_index = (siner / 5) % 7;
draw_sprite_ext(spr_enemy_aqua_redsplash, image_index, _x, _y, 2, 2, 0, c_white, 1);
surface_reset_target();
draw_surface(surf, x, y);

if (!instance_exists(obj_mainchara))
	exit;

var wprog = function(arg0, arg1, arg2) {
	var _range = arg2 - arg1;
	var _progress = 0;

	if (_range != 0)
		_progress = (arg0 - arg1) / _range;
	else if (arg0 >= arg1)
		_progress = 1;

	return clamp(_progress, 0, 1);
};

var dist = point_distance(x, y, obj_mainchara.x, obj_mainchara.y);
var vol = lerp(0, 1, 1 - wprog(dist, 120, 320)) * 0.7;

if (vol > 0) {
	if (image_index == 4)
		snd_play(snd_splash, vol, 1.1);

	if (image_index == 0)
		snd_play(snd_splash, vol, 1);
}
