x_spd = 12 + (gen_timer * 6);
y_spd = scr_wave(2, 4, 2, 0);
x_pos += x_spd;

if (cx_was != -1)
	x_pos += (camerax() - cx_was);

if (x_pos > 1280)
	x_pos -= 1280;

y_pos += y_spd;

if (y_pos > 480)
	y_pos -= 480;

petal_timer--;
cx_was = camerax();
gen_timer = obj_mainchara.x / room_width;
