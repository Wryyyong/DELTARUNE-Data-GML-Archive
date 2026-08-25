timer++;
timer2++;

if (timer == ((24 + ((10 - difficulty) * type)) - (difficulty * 2)) && type != 2) {
	timer = 0;
	var angle = choose(90, 90, 90, 70, 110);
	var xxx = random(72) - 37;

	for (var xx = -90; xx <= 90; xx += 90)
		scr_fire_bullet(obj_growtangle.x + lengthdir_x(180, angle) + xx + xxx, obj_growtangle.y + lengthdir_y(180, angle), obj_bullet_scissor, angle + 180, 6, spr_scissor_bullet, true, false, 2);
}

if (timer2 == ((25 + (10 * type)) - ((3 + type) * difficulty)) && type >= 2) {
	side *= -1;
	timer2 = 0;
	scr_fire_bullet(obj_growtangle.x + (180 * side), obj_growtangle.y + (40 * side), obj_bullet_scissor_big, 90 + (90 * side), 5, spr_scissor_bullet_big, true, false, 3);
}
