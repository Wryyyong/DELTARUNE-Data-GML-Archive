doorsolid = instance_create(x, y + 240, obj_solidblocksized);
doorsolid.image_xscale = 6;
con = 0;
init = 0;
timer = 0;
open_lerp = 0;

if (global.plot >= 430) {
	con = 2;
	open_lerp = 1;

	with (doorsolid)
		instance_destroy();
}

draw_reflection = function(arg0, arg1, arg2) {
	var xxx = x;
	var yyy = y;
	x -= arg0;
	var sh = image_yscale * sprite_get_height(spr_fcastle_bigdoor_doors);
	y = (y - arg1) + sh + 280;
	image_yscale = -image_yscale;
	var offset = lerp(0, 50, open_lerp);
	shader_set_uniform_f(arg2, (yyy + sh) - arg1);
	draw_sprite_part_ext(spr_fcastle_bigdoor_doors, 0, offset, 0, 60 - offset, 140, x, y, image_xscale, image_yscale, image_blend, image_alpha);
	draw_sprite_part_ext(spr_fcastle_bigdoor_doors, 1, 0, 0, 60 - offset, 140, x + 120 + (image_xscale * offset), y, image_xscale, image_yscale, image_blend, image_alpha);
	image_yscale = -image_yscale;
	x = xxx;
	y = yyy;
};
