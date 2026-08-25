con = 0;

if (starts_active)
	startcon = 0;

auto_regrow_timer = auto_regrow;
is_targeted = false;

if (!special) {
	var anim2 = instance_create(x - 24, y - 24, obj_animation);

	with (anim2) {
		sprite_index = spr_cutgrass_fx;
		depth = other.depth - 2;
		scr_darksize();
	}
} else {
	with (obj_waterable_flower_effects_manager)
		spawn_effect(other.x, other.y, other.rem_blend, other.depth);
}
