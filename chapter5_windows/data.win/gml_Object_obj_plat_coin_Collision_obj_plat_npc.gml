if (collect_cooldown > 0)
	exit;

if (other.name != "kris")
	exit;

collect(other.id);
