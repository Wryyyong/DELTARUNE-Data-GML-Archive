owner_objects = [];

add_object = function(arg0) {
	var struc = {
		obj: arg0.id,
		paused_dir: 0,
		paused_spd: 0,
		paused_spr: 0,
		paused_img: 0,
		paused_imgspd: 0,
		paused_grav: 0,
		paused: 0
	};
	array_push(owner_objects, struc);
};

on_pause = function() {
	var i = array_length(owner_objects) - 1;

	while (i >= 0) {
		var v = owner_objects[i];

		if (!instance_exists(v.obj)) {
			array_delete(owner_objects, i, 1);
		} else {
			if (!v.paused) {
				v.paused_dir = v.obj.direction;
				v.paused_spd = v.obj.speed;
				v.paused_spr = v.obj.sprite_index;
				v.paused_img = v.obj.image_index;
				v.paused_imgspd = v.obj.image_speed;
				v.paused_grav = v.obj.gravity;
				v.paused = 1;
			}

			v.obj.speed = 0;
			v.obj.gravity = 0;
			v.obj.image_speed = 0;
		}

		i--;
	}
};

on_unpause = function() {
	var i = array_length(owner_objects) - 1;

	while (i >= 0) {
		var v = owner_objects[i];

		if (!instance_exists(v.obj)) {
			array_delete(owner_objects, i, 1);
		} else if (v.paused) {
			v.paused = false;
			v.obj.direction = v.paused_dir;
			v.obj.speed = v.paused_spd;
			v.obj.sprite_index = v.paused_spr;
			v.obj.image_index = v.paused_img;
			v.obj.image_speed = v.paused_imgspd;
			v.obj.gravity = v.paused_grav;
		}

		i--;
	}
};
