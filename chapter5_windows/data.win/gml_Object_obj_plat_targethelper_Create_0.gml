event_inherited();
owner = -4;
hovered = false;
objectname = "AN_OBJECT";
description = "DESCRIPTION_UNSET";
inactive_message = "Can't act right now";
susie_inactive_message = "Susie is recharging.";
ralsei_inactive_message = "Ralsei is recharging.";
both_inactive_message = "Susie and Ralsei are recharging.";
act_blocked_message = "The enemy is guarding against ACTs!";
last_hovered = false;
flash = -1;
performs_culling_checks = true;
button1_activated = false;
newx = -1;
newy = -1;
active = 1;
dd = 0;
activetimer = 0;
index = instance_number(object_index);

select = function() {
	activetimer = 0;
	effect(self);
};

is_valid_target = true;
protected = false;
bwoosh = -4;
blocked = false;
effect = undefined;
char = "all";
timer = 0;
hoverlerp = 0;
cx = 0;
cy = 0;
angle = 0;
_character_active = true;
