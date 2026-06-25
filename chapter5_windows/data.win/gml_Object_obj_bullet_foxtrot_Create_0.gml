event_inherited();
direction = scr_at_player();
timer = 30;
side = choose(1, -1);
sameattacker = 1;
sameattack = 1;
ratio = 1;

cycle = function() {
	return 50 + (10 * (ratio > 2));
};
