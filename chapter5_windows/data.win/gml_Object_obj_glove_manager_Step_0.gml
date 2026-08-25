event_inherited();

if (i_ex(obj_heart))
	vspeed = scr_approach(vspeed, 0.7 + (obj_heart.wspeed / 2), 0.041666666666666664);
else
	vspeed = scr_approach(vspeed, 3, 0.041666666666666664);

if (alarm[1] != -1)
	exit;

expand += 0.07;

for (var i = 0; i < bullets; i++) {
	with (bullet[i]) {
		image_xscale = 1 + sqrt(other.grow);
		image_yscale = 1 + sqrt(other.grow);
		dist = (90 + (33 * sin(other.expand))) * other.grow;
		angle += (other.turn / dist);
		image_angle = angle;
		x = other.x + lengthdir_x(dist, angle);
		y = other.y + lengthdir_y(dist, angle);

		if (y > (obj_growtangle.y + 100))
			depth = obj_battlecontroller.depth + 1;
		else
			depth = 0;

		if ((abs(x - obj_growtangle.x) > 75 || abs(y - obj_growtangle.y) > 75) && !place_meeting(x, y, obj_growtangle))
			color = scr_approach(color, 127, 8);
		else
			color = scr_approach(color, 255, 8);

		image_blend = make_color_rgb(color, color, color);
	}
}

if (y > (obj_growtangle.y + 170) && alarm[0] == -1) {
	alarm[0] = 15;

	for (var i = 0; i < bullets; i++) {
		with (bullet[i])
			scr_lerpvar("image_alpha", 1, 0, 15);
	}

	scr_lerpvar("alpha", 1, 0, 15);
}
