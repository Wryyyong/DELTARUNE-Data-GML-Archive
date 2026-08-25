angle += scr_wave(0, 3, 2, 0);
time += 0.25;
alpha_1 = min(alpha_1 + 0.01, 1);

if (alpha_1 >= 1)
	alpha_2 = min(alpha_2 + 0.01, 1);

if (alpha_2 >= 1)
	alpha_3 = min(alpha_3 + 0.01, 1);

w1 = min(w1 + 0.01, 1);
w2 = min(w2 + 0.01, 1);
w3 = min(w3 + 0.01, 1);
