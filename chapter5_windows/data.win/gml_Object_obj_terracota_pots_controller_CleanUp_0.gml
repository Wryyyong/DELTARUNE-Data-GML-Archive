with (obj_terracota_enemy) {
	savepot1hp = other.pot1.hp;
	savepot2hp = other.pot2.hp;
	savepot3hp = other.pot3.hp;
	savepot4hp = other.pot4.hp;
	savepot5hp = other.pot5.hp;
}

with (obj_terracota_pot)
	instance_destroy();

with (obj_animation) {
	if (sprite_index == spr_explosive_shockwave)
		instance_destroy();
}
