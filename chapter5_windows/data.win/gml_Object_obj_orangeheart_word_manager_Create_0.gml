timer_goal = 24;
timer = irandom(timer_goal - 1);
b_speed = 6;
dir = 1;

if (y > scr_get_box(5))
	image_angle = 90;
else
	image_angle = -90;

depth = obj_growtangle.depth - 1;

init = function() {
	for (var a = 0; a < 5; a++) {
		with (instance_create(x, y + (timer_goal * b_speed * a * dir), obj_orangeheart_bullet_word)) {
			direction = 270;
			image_angle = direction;
			speed = other.b_speed * other.dir;
			y += (other.timer * other.dir * other.b_speed);
			wordtroller = other.id;
		}
	}
};

align_words = function() {
	with (obj_orangeheart_bullet_word) {
		if (wordtroller == other.id)
			x = other.x;
	}
};
