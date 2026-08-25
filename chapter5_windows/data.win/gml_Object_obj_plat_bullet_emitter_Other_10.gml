var _len = 0;
var _dir = shoot_angle;
var _x = x + lengthdir_x(_len, _dir);
var _y = y + lengthdir_y(_len, _dir);
var obj = ((floor(bullet_count / red_bullet_count_divide) % red_bullet_mod) == red_bullet_equals) ? bulletred : bulletblue;
bullet_count++;
var _b = instance_create_depth(_x, _y, depth - 10, obj);

with (_b) {
	speed = other.bulletspeed;
	direction = _dir;
	movedir = other.image_xscale;
	lifetime = other.bulletlifetime;
	neutralizable = true;

	if (other.bullet_step_type == 1) {
		step_func = function() {
			if (!variable_instance_exists(self, "normalspeed")) {
				normalspeed = speed;
				timer = 0;
			}

			timer++;
			speed = normalspeed + (sin(timer / 10) * 2);
			direction += (sin(timer / 3) * 6.6);
		};
	} else if (other.bullet_step_type == 2) {
		step_func = function() {
			if (!variable_instance_exists(self, "normalspeed")) {
				normalspeed = speed;
				timer = 0;
			}

			timer++;

			if ((timer % floor(lifetime / 4)) == 0)
				direction -= 90;
		};
	} else if (other.bullet_step_type == 3) {
		step_func = function() {
			if (!variable_instance_exists(self, "normalspeed")) {
				normalspeed = speed;
				timer = 0;
			}

			timer++;
			direction -= ((360 / lifetime) * movedir);
		};
	} else if (other.bullet_step_type == 4) {
		step_func = function() {
			if (!variable_instance_exists(self, "normalspeed")) {
				normalspeed = speed;
				timer = 0;
			}

			timer++;
			speed = lerp(normalspeed, -normalspeed, min(timer / lifetime));
		};
	} else if (other.bullet_step_type == 5) {
		step_func = function() {
			if (!variable_instance_exists(self, "normalspeed")) {
				normalspeed = speed;
				timer = 0;
			}

			timer++;
			speed = (normalspeed * 0.7) + (normalspeed * sin(timer / 10) * 0.3);
		};
	} else if (other.bullet_step_type == 6) {
		anchorx = x;
		anchory = y;
		start_angle = 0;
		radius = 0;
		radius_mult = 2;

		if ((other.bullet_count % 9) == 1) {
			x -= 20;
			radius = 30;
			start_angle = 180;
		}

		if ((other.bullet_count % 9) == 2) {
			x -= 40;
			radius = 60;
			start_angle = 180;
		}

		if ((other.bullet_count % 9) == 3) {
			x += 20;
			radius = 30;
			start_angle = 0;
		}

		if ((other.bullet_count % 9) == 4) {
			x += 40;
			radius = 60;
			start_angle = 0;
		}

		if ((other.bullet_count % 9) == 5) {
			y -= 20;
			radius = 30;
			start_angle = 90;
		}

		if ((other.bullet_count % 9) == 6) {
			y -= 40;
			radius = 60;
			start_angle = 90;
		}

		if ((other.bullet_count % 9) == 7) {
			y += 20;
			radius = 30;
			start_angle = 270;
		}

		if ((other.bullet_count % 9) == 8) {
			y += 40;
			radius = 60;
			start_angle = 270;
		}

		step_func = function() {
			if (!variable_instance_exists(self, "normalspeed")) {
				normalspeed = speed;
				normaldir = direction;
				speed = 0;
				direction = 0;
				timer = 0;
			}

			var dirx = lengthdir_x(normalspeed, normaldir);
			var diry = lengthdir_y(normalspeed, normaldir);
			anchorx += dirx;
			anchory += diry;
			timer++;
			start_angle -= 5;
			x = anchorx + lengthdir_x(radius * radius_mult, start_angle);
			y = anchory + lengthdir_y(radius * radius_mult, start_angle);
		};
	} else if (other.bullet_step_type == 7) {
		var count = other.custom_prop2;
		var idx = other.bullet_count % count;
		anchorx = x;
		anchory = y;
		movedir = other.image_xscale;
		start_angle = 360 + ((idx / count) * 360);
		radius = other.custom_prop1;
		radius_mult = 1;

		if ((direction % 180) == 0)
			y = anchory + lengthdir_y(radius * radius_mult, start_angle);
		else
			x = anchorx + (lengthdir_x(radius * radius_mult, start_angle) * movedir);

		step_func = function() {
			if (!variable_instance_exists(self, "normalspeed"))
				timer = 0;

			var dirx = lengthdir_x(speed, direction);
			var diry = lengthdir_y(speed, direction);
			anchorx += dirx;
			anchory += diry;
			start_angle -= 2;

			if ((direction % 180) == 0)
				y = anchory + lengthdir_y(radius * radius_mult, start_angle);
			else
				x = anchorx + (lengthdir_x(radius * radius_mult, start_angle) * movedir);
		};
	} else if (other.bullet_step_type == 8) {
		var count = other.custom_prop2;
		var idx = other.bullet_count % count;
		anchorx = x;
		anchory = y;
		movedir = other.image_xscale;
		start_angle = 360 + ((idx / count) * 360);
		radius = other.custom_prop1;
		radius_mult = 1;

		if ((direction % 180) == 0)
			y = anchory + lengthdir_y(radius * radius_mult, start_angle);
		else
			x = anchorx + (lengthdir_x(radius * radius_mult, start_angle) * movedir);
	} else if (other.bullet_step_type == 9) {
		grav = other.custom_prop1;
		timer = 0;

		step_func = function() {
			vspeed += grav;
		};
	}
}

if (axis_flip_limit > 0 && (bullet_count % axis_flip_limit) == 0)
	image_xscale *= -1;
