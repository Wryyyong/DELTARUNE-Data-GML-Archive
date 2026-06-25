with (obj_wateringcan_pedestal_huge) {
	if (holding_huge_watering_can || con == 1 || con == 2 || con == 4 || con == 5) {
		with (other)
			scr_depth();

		other.depth -= 20000;
		var d = other.depth;

		with (other.shadowcast)
			depth = d + 1;
	}
}
