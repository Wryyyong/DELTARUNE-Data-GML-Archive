if (timer >= 0 && timer < 26) {
	gpu_set_blendmode(bm_subtract);

	if (timer < 3)
		draw_set_color(merge_color(c_black, c_gray, timer / 3));
	else
		draw_set_color(c_gray);

	d_rectangle(camerax(), cameray(), camerax() + 640, cameray() + 480, false);
	draw_set_color(c_white);
	gpu_set_blendmode(bm_normal);
}

if (timer == 0)
	sound = snd_play(snd_boost, 1, 1);

if (i_ex(target)) {
	x = target.x + offset.x;
	y = target.y + offset.y;
}

var _itimer = timer / 2;
var _image = clamp(_itimer, 0, 6);

with (target) {
	draw_self();

	if (other.timer < 10) {
		gpu_set_fog(true, c_white, 0, 1);
		draw_self_ext(undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, (1 - (abs(other.timer - 5) / 5)) / 2);
		gpu_set_fog(false, c_white, 0, 1);
	}
}

_image = clamp(timer / 2, 0, 12);

if (_image < 7)
	draw_self_ext(4135, _image, x, y + 30);

timer++;

if (timer > 26) {
	visible = false;
	timer = 0;
}
