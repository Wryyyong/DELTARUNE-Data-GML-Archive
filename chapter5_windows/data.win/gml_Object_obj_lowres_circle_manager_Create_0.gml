if (instance_number(object_index) > 1)
	instance_destroy();

surf_circle = surface_create(320, 240);

draw_func = function(arg0, arg1, arg2, arg3, arg4, arg5 = 1) {
	var _writestate = gpu_get_colorwriteenable();
	var _blendstate = gpu_get_blendenable();
	var _alpha = draw_get_alpha();
	var _col = draw_get_color();
	var _atest = gpu_get_alphatestenable();
	var _blendmode = gpu_get_blendmode_ext();
	gpu_set_alphatestenable(false);
	gpu_set_colorwriteenable(true, true, true, true);
	gpu_set_blendenable(true);
	draw_set_alpha(1);

	if (!surface_exists(surf_circle))
		surf_circle = surface_create(320, 240);

	var _camx = camerax();
	var _camy = cameray();
	surface_set_target(surf_circle);
	draw_clear_alpha(c_black, arg4 ? 1 : 0);
	draw_set_color(_col);
	draw_set_alpha(arg4 ? 0 : 1);

	if (arg4)
		gpu_set_blendenable(false);

	var _ccx = (arg0 - _camx) * 0.5;
	var _ccy = (arg1 - _camy) * 0.5;

	if (arg5 == 1)
		d_circle(_ccx, _ccy, arg2, false);
	else
		d_ellipse(_ccx - arg2, _ccy - (arg2 * arg5), _ccx + arg2, _ccy + (arg2 * arg5), false);

	if (arg3 > 0) {
		gpu_set_blendmode(bm_subtract);
		gpu_set_colorwriteenable(false, false, false, true);
		d_circle((arg0 - _camx) * 0.5, (arg1 - _camy) * 0.5, arg2 - arg3, false);
		gpu_set_colorwriteenable(true, true, true, true);
		gpu_set_blendmode(bm_normal);
	}

	draw_set_alpha(1);
	surface_reset_target();
	gpu_set_blendenable(_blendstate);
	draw_set_alpha(_alpha);
	gpu_set_colorwriteenable(_writestate);
	gpu_set_alphatestenable(_atest);
	gpu_set_blendmode_ext(_blendmode[0], _blendmode[1]);
	draw_surface_stretched(surf_circle, _camx, _camy, 640, 480);
};
