global.sp = 4;
wspeed = global.sp;
image_speed = 0;
fly = 0;
darken = 1;
darkamt = 0;
dmgnoise = 0;
chargeshot_sound = -1;
canmove = 1;
instance_create(x + 10, y + 10, obj_grazebox);
boundaryup = 0;
color = 0;
z_hold = 0;
siner = 0;
z_charge = 0;
f = 2;
z_hold_f = 0;
chargeshot_delay = 0;
dash_h = 0;
slammed = false;
box_factor = 0;
grav_factor = 0;
grav_h = 0;
ticker = 0;
queue_halve = false;
halved = false;
image_thresh = 0;
xs = 1;
ys = 1;
xs2 = 1;
ys2 = 1;
dash_c = 0;
dash_act = 0;
dash_t = 0;
dash_fail_x = 64;
dash_reset_x = 320;
dash_canfail = 1;
return_ob = -1;
dash_charge = 0;
dash_charge2 = 0;
charge_sound = 0;
dash_flash = 0;
x_offset = 0;
cam_x = 2;
cam_spd = 0;
dash_max = 20;
dash_stop = 0;
lastx = x;
lastspd = 0;
freeze_wait = 0;
my_inv = 0;
dash_grav = 1;
aim_x = 0;
outline_fade = 0;
dash_buffer = 2;

for (i = 0; i < 10; i++) {
	tailx[i] = 0;
	taila[i] = i + 1;
}

min_x = 160;
boxh = 0;
boxv = 0;
dash_delay = 0;
superchargetimer = 0;
chargeshotcount = 0;
disableslow = 0;

if (button2_h())
	disableslow = 1;

remove_slow_z_buffer = 40;
windx = 0;
windy = 0;
