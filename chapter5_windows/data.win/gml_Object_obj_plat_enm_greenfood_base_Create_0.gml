event_inherited();
hp = 1;
physics = 1;
entity_gravity = 0.65;
t = 0;
f = 0.42;
image_speed = 0.25;
flower_despawn = true;
coindrops = 1;
rideable = 0;
bounce_speed = 0;
x_home = x;
y_home = y;
knockback_after_every_hit = true;
can_turn_at_ledges = 1;
petal_color = 65280;

sublast2 = function() {
	scr_plat_susie_attack_fast(self);
};

su_act.effect = sublast2;

if (instance_exists(obj_plat_player)) {
	if (obj_plat_player.x > x)
		image_xscale = -2;
}
