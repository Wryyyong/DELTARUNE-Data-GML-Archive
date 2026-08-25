event_inherited();
hit_cooldown = 0;
was_hit = 0;
object_init = 0;
attached_object = -4;
expired = false;

if (instance_exists(obj_dw_fcastle_orange_gauntlet))
	performs_culling_checks = false;

scr_plat_make_pauseable(self);

act_draw = function() {
	if (!broken)
		draw_self();
};

on_hit = function() {
};

fall_offscreen = function() {
	expired = true;
	gravity = 1;
};
