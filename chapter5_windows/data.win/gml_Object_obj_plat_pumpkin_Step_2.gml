if (i_ex(branch)) {
	branch.depth = depth - 1;
	branch.image_xscale = image_xscale;
	branch.image_yscale = image_yscale;
	branch.x = x - (6 * image_xscale);
	branch.hang_xoffset = 6 * image_xscale;
	branch.y = y + 57;

	if (branch.ralsei_ready && con == 0)
		con = 1;
}
