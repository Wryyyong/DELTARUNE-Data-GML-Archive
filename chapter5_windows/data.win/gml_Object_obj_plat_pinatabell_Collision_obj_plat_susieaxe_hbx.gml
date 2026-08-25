if (broken)
	exit;

snd_play(snd_playablebell);
explode();
rope_active = true;
on_hit(false);
var dir = point_direction(0, 0, other.hspeed, other.vspeed);
add_force(lengthdir_x(15, dir), lengthdir_y(15, dir) - 5);
