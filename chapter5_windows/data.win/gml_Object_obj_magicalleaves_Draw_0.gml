var lerpvar = scr_ease_out(image_alpha, 2);

if (lerpvar == 0)
	exit;

for (var i = 0; i < array_length(leaves); i++) {
	var l = leaves[i];
	draw_sprite_ext(l[_SPRITE], 0, lerp(l[_XXX], l[_XX], lerpvar), lerp(l[_YYY], l[_YY], lerpvar), 2, 2, lerp(l[_ROT], l[_ROT2], lerpvar), c_white, lerpvar);
}
