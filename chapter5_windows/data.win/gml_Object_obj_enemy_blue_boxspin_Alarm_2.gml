with (obj_attack_blue_revolver_bullet)
	instance_destroy();

obj_heart.y = obj_growtangle.y;
obj_heart.x = obj_growtangle.x - 10;
var tempdir = irandom(180);

for (a = 0; a < 5; a++) {
	var tempdist = 56 + random(32);
	var diroff = irandom_range(-20, 20);

	with (scr_fire_bullet(obj_heart.x + 10 + lengthdir_x(tempdist, (a * 72) + tempdir + diroff), obj_heart.y + 10 + lengthdir_y(tempdist, (a * 72) + tempdir + diroff), obj_attack_blue_revolver_bullet, 0, 0, spr_bullet_yellow)) {
		image_xscale = 2;
		image_yscale = 2;
		direction = point_direction(x, y, obj_growtangle.x, obj_growtangle.y) + 90;
		image_angle = direction;
		my_counter = other.a;
	}
}
