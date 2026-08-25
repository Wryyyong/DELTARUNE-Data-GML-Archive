function scr_platswap_lerp_in(arg0, arg1, arg2, arg3 = 1) {
	array_push(obj_platswap.transition_info, {
		object: id,
		var_name: arg0,
		start_value: arg1,
		target_value: arg2,
		type: 0
	});
}

function scr_platswap_lerp_out(arg0, arg1, arg2, arg3 = 1) {
	array_push(obj_platswap.transition_info, {
		object: id,
		var_name: arg0,
		start_value: arg1,
		target_value: arg2,
		type: 1
	});
}
