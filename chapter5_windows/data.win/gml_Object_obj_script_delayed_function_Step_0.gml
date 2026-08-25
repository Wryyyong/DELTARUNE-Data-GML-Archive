if (condition == undefined) {
	instance_destroy();
	exit;
}

if (condition()) {
	event_user(0);
	instance_destroy();
}
