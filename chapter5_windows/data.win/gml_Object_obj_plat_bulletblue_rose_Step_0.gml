event_inherited();

if (is_culled)
	exit;

if (!global.pause_plat)
	spikestimer += (spikesspeed * 0.2);
