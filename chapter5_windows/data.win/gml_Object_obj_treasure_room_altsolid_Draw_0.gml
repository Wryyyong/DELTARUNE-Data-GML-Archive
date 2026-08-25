draw_self();

if (scr_debug()) {
	var count = 0;

	if (itemflag == 1999)
		draw_text_debug(x, y + (count * 10), "needs flag", undefined, 65535);

	count++;

	if (itemtype == "item" && itemidchest == 0)
		draw_text_debug(x, y + (count * 10), "needs item", undefined, 255);

	count++;
}
