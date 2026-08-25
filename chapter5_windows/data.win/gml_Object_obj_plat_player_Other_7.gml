if (animation_override)
	exit;

if (turn_anim && sprite_index == spr_kris_plat_turn)
	sprite_index = spr_kris_plat_idle;

turn_anim = false;

if (runstop_anim && sprite_index == spr_kris_plat_runstop)
	sprite_index = spr_kris_plat_idle;

runstop_anim = false;

if (attacking) {
	if (grounded)
		sprite_index = spr_kris_plat_idle;
	else
		sprite_index = spr_kris_jump_down;

	attacking = false;

	if (jumping)
		jumping = 2;
}

if (land_anim)
	sprite_index = spr_kris_plat_idle;

land_anim = false;
