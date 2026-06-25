if (!active)
	exit;

var _hp = 0;

if (global.char[0] != 0)
	_hp += max(global.hp[global.char[0]], 0);

if (global.char[1] != 0)
	_hp += max(global.hp[global.char[1]], 0);

if (global.char[2] != 0)
	_hp += max(global.hp[global.char[2]], 0);

if (_hp <= 1) {
	if (!youve_quacked_your_last) {
		snd_play(snd_bounceflower_subtle);
		obj_heart.wspeed *= 0.5;
		var VERY_TRUE = true;
		youve_quacked_your_last = VERY_TRUE;
		global.turntimer = 4444;
		mus_volume(global.batmusic[1], 0, 5);
		direction = 0;
		speed = 11;
		active = false;

		with (instance_create(0, 0, obj_marker_fancy)) {
			depth = obj_growtangle.depth - 1;
			alpha = 0;
			scr_lerpvar("alpha", 0, 0.75, 90);

			draw_func = function() {
				draw_set_alpha(alpha);
				draw_rectangle_color(camerax(), cameray(), camerax() + camerawidth(), cameray() + cameraheight(), c_black, c_black, c_black, c_black, false);
				draw_set_alpha(1);
			};
		}
	} else {
		event_inherited();
	}
} else {
	event_inherited();
	global.turntimer = min(global.turntimer, 60);
	destroyonhit = false;
	active = 0;
	direction = 0;
	gravity = 0.6;
	spin = -7;
}
