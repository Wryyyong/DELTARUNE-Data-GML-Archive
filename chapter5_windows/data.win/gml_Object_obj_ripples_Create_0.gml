u_center = shader_get_uniform(shd_ripple, "rippleCenter");
u_rad = shader_get_uniform(shd_ripple, "rippleRad");
u_banding = shader_get_uniform(shd_ripple, "rippleBanding");
u_fading = shader_get_uniform(shd_ripple, "rippleFading");
ripples = [];

MakeRipple = function(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14) {
	var _ripple = {
		x: arg0,
		y: arg1,
		rad: arg3,
		radstart: arg3,
		life: arg9,
		lifemax: arg9,
		radmax: arg2,
		col: arg5,
		hsp: arg6,
		vsp: arg7,
		fric: arg8,
		thickness: arg4,
		curve: arg10,
		yratio: arg11,
		blend: arg12,
		banding: arg13,
		fading: arg14
	};
	array_push(ripples, _ripple);
	return _ripple;
};

surf_ripples = -4;
curves = [animcurve_get_channel(4, "norm"), animcurve_get_channel(4, "slow"), animcurve_get_channel(1, "x"), animcurve_get_channel(1, "y"), animcurve_get_channel(3, "lancer_spinspeed"), animcurve_get_channel(3, "fusuma"), animcurve_get_channel(3, "fusuma_close"), animcurve_get_channel(4, "inverse"), animcurve_get_channel(4, "in")];
blend = c_black;
