for (var i = 0; i < _layercount; i++) {
	with (layers[i])
		x -= (64 * hspeed);
}

with (obj_parallax_cliffs_moving_layers_back)
	visible = other.visible;

with (obj_parallax_cliffs_moving_layers)
	visible = other.visible;
