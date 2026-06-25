if (draw_shi_aura && instance_exists(npc_shi) && instance_exists(npc_shi.marker)) {
	with (npc_shi.marker)
		draw_enemyaura(false, undefined, undefined, undefined, true);
}
