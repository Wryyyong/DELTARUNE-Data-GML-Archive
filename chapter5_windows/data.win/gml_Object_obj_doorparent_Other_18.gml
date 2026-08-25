with (obj_plat_player) {
	door_direction = sign(obj_plat_player.hspeed);
	roomenterfreezeend = 1;
	hold_jump = key_jump;
}

with (obj_mainchara) {
	roomenterfreezeend = 1;

	if (holding_item != -4 && other.doorKeepHeldItem) {
		with (obj_helditem) {
			if (held) {
				if (object_index == obj_wateringcan) {
					if (mode == 1)
						global.flag[1332] = 2;
					else
						global.flag[1332] = 1;
				}

				if (object_index == obj_pinwheel_held)
					global.flag[1332] = 3;
			}
		}
	} else {
		global.flag[1332] = 0;
	}
}

if (doorPreset > 0) {
	if (doorPreset == 1) {
		doorDelay = 14;
		doorPostDelay = 6;
		doorSound = snd_dooropen;
		doorSound2 = snd_doorclose;
	} else if (doorPreset == 2) {
		doorDelay = 16;
		doorPostDelay = 6;
		doorSound = snd_escaped;
	}
}

if (doorFadeMusic) {
	alarm[3] = doorFadeMusicTime;
	mus_volume(global.currentsong[1], 0, alarm[3]);

	if (doorDelay <= doorFadeMusicTime)
		doorDelay = doorFadeMusicTime + 1;
}

if (doorDelay > 0)
	alarm[2] = doorDelay;

if (doorSound != -1)
	snd_play(doorSound);

if (i_ex(obj_fadeout)) {
	var off = 0;

	if (os_type == os_macosx)
		off = 1;

	if (alarm[2] > 0)
		obj_fadeout.fadespeed = 1 / (alarm[2] - off);
}

with (obj_overworldbulletparent)
	active = 0;
