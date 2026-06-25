global.entrance = 1;
event_user(7);
instance_create(0, 0, obj_persistentfadein);
room_goto(i_ex(obj_plat_player) ? platDoorRoom : doorRoom);
