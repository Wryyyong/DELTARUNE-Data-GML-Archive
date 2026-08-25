var _hspeed = lengthdir_x(stored_speed, direction);
var _vspeed = lengthdir_y(stored_speed, direction);
var newdir = direction;

if (!place_meeting(x - _hspeed, y, obj_plat_block) && (!fusuma_bounce || !place_meeting(x - _hspeed, y, obj_plat_fusumawall))) {
	newdir = 180 - newdir;
} else if (!place_meeting(x, y - _vspeed, obj_plat_block) && (!fusuma_bounce || !place_meeting(x, y - _vspeed, obj_plat_fusumawall))) {
	newdir = -1 * newdir;
} else if (!place_meeting(x - _hspeed, y - _vspeed, obj_plat_block) && (!fusuma_bounce || !place_meeting(x - _hspeed, y - _vspeed, obj_plat_fusumawall))) {
	newdir = 180 - newdir;
	newdir = -1 * newdir;
} else {
}

direction = newdir;
image_angle = direction;
