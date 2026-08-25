if (!active)
	exit;

if (global.pause_plat)
	exit;

timer++;

if (strength > 1)
	strength = scr_movetowards(strength, 3, 0.2);

if (strength > 1.4)
	trail_strength = scr_movetowards(trail_strength, 1, 0.016666666666666666);

ys = scr_platswap_yscale();

if (!scr_onscreen_tolerance(id, 100))
	exit;

if (timer >= rate) {
	var _leaf = ((count % 3) == 0) ? instance_create(x, y + (ys[0] * 30), obj_whirlwind_particle) : instance_create(x, y, obj_leaf_storm);
	_leaf.siner = random(62.83185307179586);
	_leaf.lifetime = lifetime;
	_leaf.style = style;
	_leaf.owner = id;
	timer = 0;
	_leaf.depth = depth;

	if ((count % 9) == 0) {
		var _windtrail = instance_create(x, y, obj_wind_trail);
		_windtrail.direction = (trailcount * 30) + irandom_range(-30, 30);
		_windtrail.owner = id;
		_windtrail.depth = depth;
		_windtrail.rising = true;
		trailcount++;
	}

	count++;
}
