event_inherited();
damage = 92;
target = 4;
timer++;

if (timer == 3) {
	grazed = 0;
	timer = 0;
}

if (stall)
	stall--;

if (stall == 0 && point_distance(x, y, obj_heart.x + 10, obj_heart.y + 10) < 65) {
	stall = 15 + ceil(abs(image_angle) / 7);
	scr_lerpvar("image_angle", image_angle, flip * 40, stall, 1);
	flip *= -1;
} else if (stall == 0 && image_angle != 0) {
	stall = 15;
	scr_lerpvar("image_angle", image_angle, 0, 14, 1, "out");
}
