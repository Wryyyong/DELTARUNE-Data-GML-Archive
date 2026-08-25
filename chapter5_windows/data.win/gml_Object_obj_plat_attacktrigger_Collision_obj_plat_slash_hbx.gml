if (slash_cooldown > 0)
	exit;

slash_count++;
scr_delay_var("slash_cooldown", 0, 12);
on_slash();
