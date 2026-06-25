if (!can_plat_hit)
	exit;

can_plat_hit = false;
scr_delay_var("can_plat_hit", true, 7);

with (obj_plat_zipline)
	event_user(1);

snd_play(snd_bell);

with (scr_afterimage_monochrome(16777215, true)) {
	depth = other.depth - 1;
	fadeSpeed = 0.2;
}
