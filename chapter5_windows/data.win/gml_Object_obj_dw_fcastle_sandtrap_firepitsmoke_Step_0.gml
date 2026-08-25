timer++;
siner++;

if (timer >= timertarg) {
	timertarg = random_range(12, 18);
	timer = 0;
	array_push(smokepuff, {
		x: x,
		y: y,
		alpha: 0,
		size: random_range(15, 20),
		dir: random_range(-15, 15),
		vfric: random_range(0.03, 0.04),
		hfric: random_range(0.02, 0.05),
		vspd: (abs(cos(other.siner / 60)) * 1.25) + 0.75,
		hspd: sin(other.siner / 15),
		timer: 0
	});
}

var cleanup = [];

for (var i = 0; i < array_length(smokepuff); i++) {
	with (smokepuff[i]) {
		timer++;
		alpha = lerp(alpha, 1, 0.125);
		hspd -= (sign(hspd) * hfric);
		vspd -= (sign(vspd) * vfric);
		x += hspd;
		y -= vspd;
		size = lerp(size, -0.1, 1/15);

		if (size <= 0)
			array_insert(cleanup, 0, i);
	}
}

for (var i = 0; i < array_length(cleanup); i++)
	array_delete(smokepuff, cleanup[i], 1);
