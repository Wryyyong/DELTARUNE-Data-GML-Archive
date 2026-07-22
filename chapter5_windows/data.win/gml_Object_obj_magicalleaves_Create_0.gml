depth = 700000;
triggered = 0;
image_alpha = 0;
_SPRITE = 0;
_XX = 1;
_YY = 2;
_XXX = 3;
_YYY = 4;
_ROT = 5;
_ROT2 = 6;
leaves = [];

for (var i = 0; i < 20; i++) {
	var leafmarker = [choose(4948, 5606, 3864), x + random_range(0, 40), y + random_range(0, 40), x + random_range(-100, 140), y + random_range(-100, 140), random_range(0, 360), random_range(0, 360)];
	array_push(leaves, leafmarker);
}

image_xscale = 18;
image_yscale = 18;
x -= 160;
y -= 160;
