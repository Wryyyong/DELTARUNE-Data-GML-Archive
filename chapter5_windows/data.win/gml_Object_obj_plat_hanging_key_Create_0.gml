event_inherited();
hit_cooldown = 0;

on_hit = function(arg0) {
};

act_draw = function() {
	if (!broken)
		draw_self();
};

sprite_index = spr_fcastle_orange_key_hanging;
ropecolor = 255;
