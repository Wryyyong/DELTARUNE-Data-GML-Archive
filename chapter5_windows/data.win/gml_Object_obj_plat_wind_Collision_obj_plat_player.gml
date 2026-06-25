if (!affects_plat_player)
	exit;

if (other.grounded)
	exit;

if (other.targetmode)
	exit;

other.vspeed -= 2.5;
