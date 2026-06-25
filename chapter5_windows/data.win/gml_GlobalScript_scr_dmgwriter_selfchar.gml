function scr_dmgwriter_selfchar() {
	if (tu < -1)
		tu = -1;

	return instance_create(x, (y + myheight) - 40 - 24 - (tu * 20), obj_dmgwriter);
}
