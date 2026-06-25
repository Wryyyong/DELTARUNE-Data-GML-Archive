with (obj_darkcontroller)
	charcon = 0;

global.msc = 0;
global.typer = 5;

if (global.darkzone == 1)
	global.typer = 6;

global.fc = 0;
global.fe = 0;
global.interact = 1;

if (image_index == 0) {
	snd_play(snd_locker);

	for (i = 0; i < 12; i += 1) {
		var marker = instance_create((x + random_range(0, sprite_width)) - 10, y + 10, obj_marker);

		with (marker) {
			depth = other.depth - 2;
			sprite_index = choose(spr_leaf_fall, spr_leaf_fall2, spr_leaf_fall3);
			vspeed = random_range(-12, -4);
			hspeed = random_range(-1, 1);
			scr_darksize();
			friction = 0.2;
			gravity = 0.3;
			image_speed = random_range(0.2, 0.35);
			scr_doom(self, random_range(30, 150));
			scr_lerpvar("image_alpha", 1, 0, 30);
		}
	}
}

image_index = 1;
myinteract = 1;
global.interact = 0;
