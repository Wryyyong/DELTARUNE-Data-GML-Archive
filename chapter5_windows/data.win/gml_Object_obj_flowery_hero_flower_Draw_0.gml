if (timer_on) {
	timer++;

	if (timer > 10) {
		timer = 0;

		if (hero == 1)
			flower_particle = instance_create_depth((x - 4) + irandom(50), y + 5, depth + 1, obj_marker);

		if (hero == 2)
			flower_particle = instance_create_depth((x - 32) + irandom(50), y + 5, depth + 1, obj_marker);

		if (hero == 3)
			flower_particle = instance_create_depth((x - 30) + irandom(50), y + 5, depth + 1, obj_marker);

		flower_particle.sprite_index = spr_sparestar_anim;
		flower_particle.image_index = 3;
		flower_particle.image_speed = choose(1/3, 0.25, 0.2) / 2;
		flower_particle.image_xscale = 2;
		flower_particle.image_yscale = 2;
		flower_particle.vspeed = 2;
		flower_particle.gravity = 0.1;
		flower_particle.gravity_direction = 190;

		if (hero == 1)
			flower_particle.image_blend = krisflowercolor;

		if (hero == 2)
			flower_particle.image_blend = susieflowercolor;

		if (hero == 3)
			flower_particle.image_blend = ralseiflowercolor;

		with (flower_particle) {
			scr_script_delayed(scr_lerp_var_instance, (3 / image_speed) - 9, id, "image_alpha", 1, 0, 9);
			scr_script_delayed(instance_destroy, 3 / image_speed);
		}
	}

	sintimer++;
}

var _targety = sin(sintimer * 0.1) * 6;

if (con == 1) {
	_targety = 0;

	if (_y < 0.1)
		sintimer = 0;
}

_y = lerp(_y, _targety, 0.4);

if (hero == 1 && i_ex(obj_herokris)) {
	x = (obj_herokris.x - 19) + con;
	y = obj_herokris.ystart + 70 + _y;
	obj_herokris.y = obj_herokris.ystart + _y;
	sprite_index = spr_flowery_floating_flower1;
}

if (hero == 2 && i_ex(obj_herosusie)) {
	depth = obj_herosusie.depth + 1;
	x = obj_herosusie.x + 34 + con;
	y = obj_herosusie.ystart + 86 + _y;
	obj_herosusie.y = obj_herosusie.ystart + _y;
	sprite_index = spr_flowery_floating_flower1_susie;
}

if (hero == 3 && i_ex(obj_heroralsei)) {
	x = obj_heroralsei.x + 36 + con;
	y = obj_heroralsei.ystart + 89 + _y;
	obj_heroralsei.y = obj_heroralsei.ystart + _y;
	sprite_index = spr_flowery_floating_flower1_ralsei;
}

image_speed = 0.16666666666666666;
draw_self();
con = 0;
