sprite_index = spr_pxwhite;
scr_depth();
splashcolor = 15191256;

entranceSplash = function() {
	with (scr_marker_ext(x + 40, y + 138, spr_splash, 2, 2, 0, 0, splashcolor, depth - 1)) {
		snd_play(snd_splash);
		scr_lerpvar("image_index", 0, 4, 10);
		scr_doom(id, 10);
	}
};

makeExitSplash = function() {
	with (scr_marker_fancy((x - 8) + 4 + 6, y + 168, 1269)) {
		timer = 0;
		scr_size(2, 2);
		depth = other.depth - 1;
		animtime = 12;
		snd_play(snd_splash);
		image_blend = other.splashcolor;

		step_func = function() {
			timer++;
			image_index = lerp(0, 4, timer / animtime);

			if (timer == animtime)
				instance_destroy();
		};

		draw_func = function() {
			gpu_set_fog(true, image_blend, 0, 0);
			draw_self();
			draw_sprite_ext(sprite_index, image_index, (x + 120) - 40 - 8, y, -2, 2, 0, c_white, 1);
			gpu_set_fog(false, c_white, 0, 0);
		};
	}
};

var loc = findspriteinfo(spr_aqua_green_hold, "NPCs", undefined, undefined);
x = loc.x - 14;
y = loc.y - 118;
xstart = x;
ystart = y;
siner = 0;
floating = false;
w = 80;
h = 168;
surf = -4;
timer = 0;
con = 0;
version = 0;
vinit = 0;
limit = false;
aqua = {
	x: 14,
	y: 168,
	ylimit: 118,
	hsp: 0,
	vsp: 0,
	grav: 1,
	image_index: 0,
	image_speed: 0.5,
	sprite_index: spr_aqua_green_spin
};
scissors = false;
fulltimer = 0;
