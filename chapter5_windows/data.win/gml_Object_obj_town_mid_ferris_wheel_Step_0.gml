if (!_init)
	exit;

wheel_base_angle -= rotate_speed;
_spokes_sprite.image_angle = wheel_base_angle;
car_angle -= rotate_speed;
var orbit = 70;
var angle = car_angle;
var center_x = _spokes_sprite.x;
var center_y = _spokes_sprite.y;

for (var i = 0; i < array_length(_car_sprites); i++) {
	var car_sprite = _car_sprites[i];
	angle = car_angle - (73 * (i + 1));
	var car_x = lengthdir_x(orbit, angle) + center_x;
	var car_y = lengthdir_y(orbit, angle) + center_y;
	car_sprite.x = car_x;
	car_sprite.y = car_y;
}

if (car_sway) {
	timer++;
	car_sway_timer += 0.4;
	var target_angle = clamp(33 - car_sway_timer, min_shake_angle, 33);
	car_special.image_angle = target_angle * sin(car_sway_timer / 1.5);
}
