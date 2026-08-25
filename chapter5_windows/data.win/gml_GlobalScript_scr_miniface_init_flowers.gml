function scr_miniface_init_flowers() {
	var face_list = [4884, 2166, 3294, 2554, 4858, 1689];

	for (var i = 0; i < array_length(face_list); i++)
		global.writerimg[i] = face_list[i];
}
