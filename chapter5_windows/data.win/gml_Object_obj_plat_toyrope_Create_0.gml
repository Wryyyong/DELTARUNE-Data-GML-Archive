event_inherited();
hit_cooldown = 0;

on_hit = function(arg0) {
};

if (!swaying) {
	image_speed = 0;
	render_limit = nodecount;
} else {
	render_limit = 0.7 * nodecount;
}
