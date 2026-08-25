if (global.pause_plat) {
	if (last_speed == -4)
		last_speed = speed;

	speed = 0;
	exit;
} else {
	if (last_speed != -4) {
		speed = last_speed;
		last_speed = -4;
	}

	timer++;
}

if (timer < 10)
	wid += widspeed;

if (timer < timermax && (timer % 3) == 0) {
	add_points(2);
	direction += (sin((timer * freq) + wave_offset) * amp);
}

if (timer >= (timermax * 0.35) && (timer % 4) == 0) {
	xstart = points[0][0];
	ystart = points[0][1];
	array_delete(points, 0, 1);
}

var widthmult = 0;
var ptscount = array_length(points);
var vertlen = 0;
var vertlistlen = array_length(vertlist);

for (var i = 0; i < ptscount; i++) {
	points[i][0] += lengthdir_x(1, direction);
	points[i][1] += lengthdir_y(1, direction);
	var dx = lengthdir_x(points[i][2], points[i][3] + 90) * widthmult * max(wid, 0);
	var dy = lengthdir_y(points[i][2], points[i][3] + 90) * widthmult * max(wid, 0);

	if (vertlen <= vertlistlen) {
		array_push(vertlist, points[i][0] + dx);
		array_push(vertlist, points[i][1] + dy);
		array_push(vertlist, points[i][0] - dx);
		array_push(vertlist, points[i][1] - dy);
	} else {
		vertlist[vertlen] = points[i][0] + dx;

		if (vertlen <= (vertlistlen + 1)) {
			array_push(vertlist, points[i][1] + dy);
			array_push(vertlist, points[i][0] - dx);
			array_push(vertlist, points[i][1] - dy);
		} else {
			vertlist[vertlen + 1] = points[i][1] + dy;

			if (vertlen <= (vertlistlen + 2)) {
				array_push(vertlist, points[i][0] - dx);
				array_push(vertlist, points[i][1] - dy);
			} else {
				vertlist[vertlen + 2] = points[i][0] - dx;

				if (vertlen <= (vertlistlen + 3))
					array_push(vertlist, points[i][1] - dy);
				else
					vertlist[vertlen + 3] = points[i][1] - dy;
			}
		}
	}

	vertlen += 4;
	widthmult += 0.1;

	if (i > (ptscount - 5))
		widthmult -= 0.2;

	widthmult = clamp01(widthmult);
}

if (vertlen < vertlistlen)
	array_delete(vertlist, vertlen, vertlistlen - vertlen);

if (timer >= timermax && array_length(points) < 2)
	instance_destroy();
