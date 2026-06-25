if (image_xscale > 1) {
	var _smoke = instance_create_depth((x - 24) + random(48), (y - 24) + random(48), depth + 1, obj_pinkmeteorfire);
	image_xscale *= (0.5 + random(0.25));
	image_yscale = image_xscale;
	_smoke.direction = image_angle + 90;
	_smoke.speed = 2 + random(4);
}
