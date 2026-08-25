if (i_ex(obj_growtangle)) {
	x = obj_growtangle.x - 75;
	y = obj_growtangle.y + 80;
}

pot1 = instance_create(x + 0, y, obj_terracota_pot);
pot2 = instance_create(x + 30, y, obj_terracota_pot);
pot3 = instance_create(x + 60, y, obj_terracota_pot);
pot4 = instance_create(x + 90, y, obj_terracota_pot);
pot5 = instance_create(x + 120, y, obj_terracota_pot);
timer = 0;
timermax = 1;
count = 0;
difficulty = 0;
pattern = choose(0, 1, 2);
lastchosenpot = -1;
lastlastchosenpot = -1;
lastlastlastchosenpot = -1;
lastchosenplant = -1;
lastlastchosenplant = -1;

if (i_ex(obj_terracota_enemy)) {
	pot1.hp = obj_terracota_enemy.savepot1hp;
	pot2.hp = obj_terracota_enemy.savepot2hp;
	pot3.hp = obj_terracota_enemy.savepot3hp;
	pot4.hp = obj_terracota_enemy.savepot4hp;
	pot5.hp = obj_terracota_enemy.savepot5hp;
}

endingsequence = false;
