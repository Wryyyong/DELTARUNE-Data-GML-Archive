if (menu_talk_flag == "sell") {
	scr_speaker("susie");
	msgset(0, "\\E5* You don't get money for sticking stuff in the machine^1, dumbass!/");
	msgnext("\\EK* That's like the first thing ANYONE tries./%");

	if (talk_counter > 1) {
		scr_speaker("susie");
		msgset(0, "\\E2* Let's stick Ralsei in the machine and see how much money he costs./");
		scr_anyface_next("ralsei", 32);
		msgnext("\\EW* That's STILL not how it works!/%");
	}
} else if (menu_talk_flag == "talk") {
	scr_speaker("no_name");
	msgset(0, "* (The vending machine did not respond.)/%");
} else if (menu_talk_flag == "drink") {
	var drink_event = instance_create(0, 0, obj_dw_fcastle_cafe_drink);
	drink_event.start();
}

for (var i = 0; i < array_length(customMenuTalkFlags); i++) {
	if (customMenuTalkFlags[i][0] != "" && customMenuTalkFlags[i][0] == menu_talk_flag)
		customMenuTalkFlags[i][1]();
}
