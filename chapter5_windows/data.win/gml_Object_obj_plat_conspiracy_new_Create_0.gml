nodecount *= 2;
nodelength *= 0.5;
event_inherited();
hit_cooldown = 0;
spin_cooldown = 0;
render_limit = 0.7 * nodecount;
anim_timer = random_range(0, 4);

on_hit = function(arg0) {
};

depth = max(depth, 50000);
scatter_on_hit = true;
parallax_x = x;
parallax_y = y;
