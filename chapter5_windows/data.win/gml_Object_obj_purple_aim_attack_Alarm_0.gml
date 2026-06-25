state = "moving";
var _target_x = x;
var _target_y = y;

if (i_ex(obj_heart)) {
	_target_x = mean(ds_list_find_value(battle_data, 0)._x, ds_list_find_value(battle_data, 1)._x, ds_list_find_value(battle_data, 2)._x, ds_list_find_value(battle_data, 3)._x, ds_list_find_value(battle_data, 4)._x);
	_target_y = mean(ds_list_find_value(battle_data, 0)._y, ds_list_find_value(battle_data, 1)._y, ds_list_find_value(battle_data, 2)._y, ds_list_find_value(battle_data, 3)._y, ds_list_find_value(battle_data, 4)._y);
}

scr_lerpvar("x", x, _target_x, 5, 1, "out");
scr_lerpvar("y", y, _target_y, 5, 1, "out");
alarm[1] = 5;
