event_inherited();
performs_culling_checks = true;
cull_buffer = 40;
spikestimer = random_range(0, 10);
spikesoffset = choose(0, 1, -1);
spikesspeed = random_range(0.3, 0.5);
damage = 35;

do_contact_kill = function() {
	with (scr_plat_vfx(3608)) {
		die_animend = 1;
		depth -= 1;
	}
};
