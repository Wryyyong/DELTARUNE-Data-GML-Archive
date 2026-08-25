exit;
scr_get_vxy(0);
draw_sprite_ext(spr_petal_border, 0, vx + (vw / 2), vy + letterbox_h, vw / 32, 4, angle, color, alpha);
draw_sprite_ext(spr_petal_border, 0, vx + (vw / 2), (vy + vh) - letterbox_h, vw / 32, -4, angle, color, alpha);
var _hp = 0;

if (instance_exists(owner))
	_hp = owner.timer / owner.timermax;

var _petals = petals;
var _imgnum = 7;
var _hpframes = _petals * _imgnum * _hp;
var i = _petals - 1;

while (i >= 0) {
	var _x = vx + petals_xstart;
	var _y = vy + petals_ystart + letterbox_h;
	_x += lengthdir_x(petals_offset + (petals_spacing * i), 180 + angle);
	_y += lengthdir_y(petals_offset + (petals_spacing * i), 180 + angle);
	var _img = clamp(_imgnum - _hpframes, 0, _imgnum - 0.1);
	var _t = t + (i * 22);
	var _angle = sin(_t * 0.10471975511965977) * 10;

	if (instance_exists(petal[i])) {
		petal[i].image_index = _img;

		if (petal[i].border_fixate && petal[i].wait <= 0) {
			draw_sprite_ext(petal[i].sprite_index, _img, _x, _y, petal[i].image_xscale, petal[i].image_yscale, _angle + petal[i].image_angle, c_white, 1);
			petal[i].visible = 0;
		} else {
			petal[i].visible = 1;
		}
	}

	_hpframes -= _imgnum;
	i--;
}
