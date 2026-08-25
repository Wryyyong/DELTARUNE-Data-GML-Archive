if (other.blocked)
	exit;

array_push(overlapping_acts, other);
other.blocked = true;
