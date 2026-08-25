if (watering_can_gone)
	exit;

if (holding_huge_watering_can) {
	con = 4;
	timer = 0;
	global.interact = 1;
} else {
	con = 1;
	timer = 0;
	global.interact = 1;
}
