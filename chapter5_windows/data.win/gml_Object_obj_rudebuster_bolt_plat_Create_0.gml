target = 43843743;
damage = 1;
star = 0;
caster = 0;
owner = -4;
image_alpha = 0;
image_xscale = 2;
image_yscale = 2;
image_speed = 1;

for (i = 0; i < 10; i += 1) {
	prevx[i] = x;
	prevy[i] = y;
}

a = 0;
targetx = 0;
targety = 0;
t = 0;
tmax = 4;
siner = 0;
explodes = true;
explode = 0;
maxaft = 0;
bolt_timer = 0;
chosen_bolt = 0;
final_bolt = 0;
interim_target_x = 0;
interim_target_reached = true;
_hspeed = -999;
_vspeed = 0;
lockdamage = false;
can_hit_player = false;
red = 0;
battlemode = 1;

if (global.fighting == 0)
	battlemode = 0;
