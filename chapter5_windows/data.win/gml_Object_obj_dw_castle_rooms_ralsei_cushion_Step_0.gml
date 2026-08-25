if (_hit_cushion) {
	_timer++;

	if (_timer == 1) {
		_marker.visible = 1;
		scr_lerp_var_instance(_marker, "image_yscale", 0.5, 2, 15, -2, "out");

		with (_marker)
			scr_shakeobj_ext(id, 10, 2, 1);
	}

	if (_timer == 20) {
		with (_marker) {
			visible = 0;
			var defeatanim = instance_create(x, y, obj_defeatanim);
			defeatanim.sprite_index = sprite_index;
			defeatanim.image_xscale = image_xscale;
			defeatanim.image_yscale = image_yscale;
		}

		_hit_cushion = false;
	}
}

if (_heal_cushion) {
	_timer++;

	if (_timer == 1) {
		snd_play(snd_power);

		with (_marker) {
			image_alpha = 0;
			x = xstart;
			y = ystart;
			visible = true;
			scr_lerpvar("image_alpha", 0, 1, 12);
		}

		var healanim = instance_create(_marker.x - 48, _marker.y - 48, obj_healanim);
		healanim.target = _marker.id;
		_heal_cushion = false;
	}
}
