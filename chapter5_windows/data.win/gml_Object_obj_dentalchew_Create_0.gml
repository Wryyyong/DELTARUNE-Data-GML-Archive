action = 0;
vspeed = irandom_range(1, 5);
end_point = irandom_range(60, 200);
sfx = snd_loop(snd_kikkyshift);
snd_volume(sfx, 0.5, 0);
snd_pitch(sfx, random_range(0.8, 1.2));
