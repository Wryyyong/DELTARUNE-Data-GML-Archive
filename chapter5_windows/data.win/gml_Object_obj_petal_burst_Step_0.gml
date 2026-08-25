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
var i = num_particles - 1;

while (i >= 0) {
	with (particle_data[i]) {
		if (speed < 5)
			friction = 0.4;

		if (speed < 2)
			fallspeed = scr_movetowards(fallspeed, 2, 0.1);

		y += fallspeed;
		x += (sin(siner / 15) * (fallspeed / 2));
		siner++;
		image_speed = 1 + (speed / 15);
		image_index += (image_speed / 3);
		speed = scr_movetowards(speed, 0, friction);
		x += lengthdir_x(speed, direction);
		y += lengthdir_y(speed, direction);

		if (y > _cam_bottom)
			array_delete(other.particle_data, i, 1);
	}

	i--;
}
