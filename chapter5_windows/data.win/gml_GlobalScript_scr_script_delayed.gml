function scr_script_delayed() {
	var __scriptdelay = instance_create(0, 0, obj_script_delayed);
	__scriptdelay.script = argument[0];
	__scriptdelay.alarm[0] = argument[1];
	__scriptdelay.target = id;

	for (var __i = 0; __i < (argument_count - 2); __i++)
		__scriptdelay.script_arg[__i] = argument[__i + 2];

	__scriptdelay.arg_count = argument_count - 2;
	return __scriptdelay;
}

function scr_script_delayed_until() {
	var __scriptdelay = instance_create(0, 0, obj_script_delayed_function);
	__scriptdelay.script = argument[0];
	__scriptdelay.condition = argument[1];
	__scriptdelay.target = id;

	for (var __i = 0; __i < (argument_count - 2); __i++)
		__scriptdelay.script_arg[__i] = argument[__i + 2];

	__scriptdelay.arg_count = argument_count - 2;
	return __scriptdelay;
}

function delay_function(arg0, arg1) {
	return scr_script_delayed(arg0, arg1);
}
