if (!active)
	exit;

timer++;

if (timer >= rate) {
	var _leaf = instance_create(x, y, obj_leaf_storm);
	_leaf.siner = random(62.83185307179586);
	_leaf.lifetime = lifetime;
	_leaf.style = style;
	timer = 0;
}
