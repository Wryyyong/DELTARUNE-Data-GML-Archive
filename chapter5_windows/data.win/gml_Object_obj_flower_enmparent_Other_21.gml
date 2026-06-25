shake = 16;
h_knockback = hit_other.image_xscale * 5.5;
v_knockback = -10;
spawn_death_coins();
hspeed = 0;
vspeed = 0;
alarm[2] = 8;
alarm[3] = 4;
alarm[4] = ceil(15 - abs(hp));
