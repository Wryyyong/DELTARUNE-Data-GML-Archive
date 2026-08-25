if (other.owner != obj_plat_player.id)
	exit;

if (global.pause_plat)
	exit;

if (disabled)
	exit;

if (!player_slashable)
	exit;

event_user(0);
