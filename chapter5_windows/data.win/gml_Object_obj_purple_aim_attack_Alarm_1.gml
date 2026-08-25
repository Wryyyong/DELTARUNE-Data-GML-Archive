state = "attack";
scr_lerpvar("my_scale1", 1.8, 2, 28);
scr_lerpvar("my_scale2", 2.2, 2, 28);
snd_play(snd_bombfall);
snd_play_delay(snd_bombfall, 3);
snd_play_delay(snd_bombfall, 6);
