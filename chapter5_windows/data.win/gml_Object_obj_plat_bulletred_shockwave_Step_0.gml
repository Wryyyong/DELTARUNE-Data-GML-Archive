if (!init) {
	init = true;
	_hs = hspeed * 2;
	scr_lerpvar("image_yscale", image_yscale, image_yscale * 2, 15, 1, "out");
}

timer++;

if (timer == 15)
	scr_lerpvar("image_yscale", image_yscale, 0, 15, 2, "in");

if (timer >= 15)
	hspeed = scr_approach(hspeed, 0, abs(_hs) / (lifetime - 15));
else
	hspeed = scr_approach(hspeed, _hs, abs(_hs) / 15);

if (timer >= (lifetime * 0.6))
	damage = 0;

var ground = instance_place(x, y + 10, obj_plat_floor);

if (instance_exists(ground)) {
	y = ground.y;
} else {
	ground = instance_place(x, y + 10, obj_plat_slope);

	if (instance_exists(ground)) {
		var dist = abs((x - ground.bbox_left) / (ground.bbox_right - ground.bbox_left));

		if (ground.image_xscale < 0)
			dist = -dist + 1;

		y = lerp(ground.y1, ground.y2, dist);
	} else {
		hspeed = 0;
		damage = 0;
		neutralized = 999;
	}
}
