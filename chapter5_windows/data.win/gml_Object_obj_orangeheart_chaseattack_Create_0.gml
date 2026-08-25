enum UnknownEnum {
	Value_0,
	Value_1
}

event_inherited();
scr_bullet_init();
event_inherited();
active = true;
timer = 0;
siner = 0;
myspeed = 10;
mymaxspeed = 18;
scr_size(-40, 480);
sprite_index = spr_pxwhite;
depth = obj_growtangle.depth - 50;
orangeheartControlled = 1;
minimummyspeed = 0.5;
sprite = spr_chasewall;
chase_y = obj_orangeheart.y + 10;
state = UnknownEnum.Value_0;
topspeed = 0;
destroyonhit = false;

if (i_ex(obj_flowery_enemy)) {
	target = obj_flowery_enemy.target;
	damage = obj_flowery_enemy.damage;
}

blast_target = -4;
blast_timer = 0;
blast_radius = 0;

blast_off = function(arg0) {
	blast_target = arg0;
	state = UnknownEnum.Value_1;
};
