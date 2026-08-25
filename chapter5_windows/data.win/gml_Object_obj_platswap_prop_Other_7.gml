switch (sprite_index) {
	case spr_kris_plat_slash_air:
	case spr_kris_plat_slash_ground:
		sprite_index = spr_kris_plat_land;
		break;

	case spr_kris_plat_land:
	case spr_kris_plat_runstop:
	case spr_kris_plat_turn:
		sprite_index = spr_kris_plat_idle;
		break;

	case spr_kris_plat_run:
		sprite_index = spr_kris_plat_runstop;
		break;
}
