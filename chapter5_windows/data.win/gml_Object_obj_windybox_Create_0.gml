for (xnum = 0; xnum < 4; xnum++) {
	for (ynum = 0; ynum < 4; ynum++) {
		xstar[xnum][ynum] = x + (xnum * 50) + 25 + random(25);
		ystar[xnum][ynum] = y + (ynum * 50) + 25 + random(25);
		xspeed[xnum][ynum] = -5 - random(3.5);
	}
}

scaler = -0.15;
wind_sound = snd_loop(snd_strongwind_loop);
snd_volume(wind_sound, 0, 0);
snd_volume(wind_sound, 0.6, 60);
