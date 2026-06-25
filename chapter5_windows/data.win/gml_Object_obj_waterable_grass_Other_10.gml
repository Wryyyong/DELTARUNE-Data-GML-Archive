con = 0;
auto_regrow_timer = regrow_timer;
is_targeted = false;
var anim2 = instance_create(x, y, obj_animation);

with (anim2) {
	sprite_index = spr_cutgrass_fx;
	depth = other.depth - 2;
	scr_darksize();
}
