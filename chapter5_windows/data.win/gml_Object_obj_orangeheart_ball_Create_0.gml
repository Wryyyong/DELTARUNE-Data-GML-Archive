event_inherited();
isball = true;
scr_sizeexact(48, 48);
vsp = random_range(4, 8) * choose(-1, 1);
hsp = random_range(6, 10);
basehsp = hsp;
basevsp = vsp;
inboundsonly = true;
isball = true;

if (i_ex(obj_flowery_enemy)) {
	target = obj_flowery_enemy.target;
	damage = obj_flowery_enemy.damage;
}
