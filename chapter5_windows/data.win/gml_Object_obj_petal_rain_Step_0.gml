if (!init) {
	init = true;
	var _sprite_count = array_length(sprites);
	var _theta = spread / (count - 1);

	for (i = 0; i < count; i++) {
		var _data = scr_copy_struct(default_particle_data);
		_data.direction = (direction - (spread / 2)) + (_theta * i) + irandom_range(-deviation, deviation);
		_data.speed = random_range(min_speed, max_speed) * 1.5;
		_data.friction = 1.5;
		_data.siner = random(94.24777960769379);
		_data.image_blend = image_blend;
		_data.sprite_index = sprites[irandom(_sprite_count - 1)];
		_data.image_index = irandom(3);
		_data.image_blend = c_white;
		_data.x = x;
		_data.y = y;
		array_push(particle_data, _data);
	}
}

var num_particles = array_length(particle_data);
var _cam_bottom = camera_get_view_y(view_camera[0]) + 500;
var _cam_left = camera_get_view_x(view_camera[0]) - 30;
var i = num_particles - 1;

while (i >= 0) {
	with (particle_data[i]) {
		y += fallspeed;
		x += (sin(siner / 15) - 4);
		siner++;
		image_index += (image_speed / 3);

		if (x < _cam_left)
			x += 700;

		if (y > _cam_bottom)
			array_delete(other.particle_data, i, 1);
	}

	i--;
}
