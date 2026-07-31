function scr_miniface_init_flowers() {
	var face_list = [4895, 2168, 3300, 2556, 4868, 1691];

	for (var i = 0; i < array_length(face_list); i++)
		global.writerimg[i] = face_list[i];
}
