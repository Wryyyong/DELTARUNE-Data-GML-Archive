if (forced_anim)
	exit;

if (turn_anim && sprite_draw == spr_turn)
	set_sprite(spr_idle);

turn_anim = false;

if (runstop_anim && sprite_draw == spr_halt)
	set_sprite(spr_idle);

runstop_anim = false;

if (land_anim)
	set_sprite(spr_idle);

land_anim = false;
