yloc = y + (sin(siner / 6) * 10);
bbox = {
	x1: x + 40,
	x2: x + 48,
	y1: yloc + 30,
	y2: (yloc + 120) - 30
};

if (con == 0) {
	var amhit = false;
	var _list = ds_list_create();
	var objType = 478;
	var _num = collision_rectangle_list(bbox.x1, bbox.y1, bbox.x2, bbox.y2, objType, false, true, _list, false);

	if (_num > 0) {
		for (var i = 0; i < _num; i++) {
			if (ds_list_find_value(_list, i).bounced) {
				amhit = true;

				with (ds_list_find_value(_list, i))
					instance_destroy();

				break;
			}
		}
	}

	ds_list_destroy(_list);

	if (amhit) {
		con = 1;

		with (obj_marker) {
			if (variable_instance_exists(id, "dad")) {
				if (dad == other.id)
					instance_destroy();
			}
		}

		var memsprite = sprite_index;
		sprite_index = spr_flowery_sad_downleft;
		snd_play(snd_damage);
		var hitbuff = 4;
		scr_delay_var("con", 0, hitbuff);
		scr_delay_var("sprite_index", memsprite, hitbuff);
	}
}

if ((siner % 6) == 0) {
	with (scr_marker_ext(x, yloc, sprite_index, 2, 2, undefined, 0, undefined, depth + 1)) {
		dad = other.id;
		hspeed = 8;
		image_speed = 0;
		var lifetime = 12;
		scr_doom(id, lifetime);
		scr_lerpvar("image_alpha", 1, 0, lifetime);
		orangeheartControlled = true;
	}
}
