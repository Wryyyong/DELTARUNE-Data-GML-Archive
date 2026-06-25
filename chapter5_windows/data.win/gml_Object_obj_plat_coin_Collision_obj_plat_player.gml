if (collect_cooldown > 0)
	exit;

if (!visible)
	exit;

var target = other.id;

with (obj_plat_npc) {
	if (name == "kris")
		target = id;
}

collect(target);
