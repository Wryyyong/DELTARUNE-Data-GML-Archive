var _len = 2;
var _dir = shoot_angle;
var _x = xx + lengthdir_x(_len, _dir);
var _y = yy + lengthdir_y(_len, _dir);
var obj = ((floor(bullet_count / red_bullet_count_divide) % red_bullet_mod) == red_bullet_equals) ? 38 : 900;
bullet_count++;
var _b = instance_create_depth(_x, _y, depth - 10, obj);

with (_b) {
	speed = other.bulletspeed;
	direction = _dir;
	lifetime = other.bulletlifetime;
	neutralizable = true;

	if (other.patterntype == 0) {
	}
}

on_bullet_spawn(_b);
