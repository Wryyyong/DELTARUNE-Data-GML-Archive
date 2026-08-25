snd_free_all();
global.currentsong[0] = snd_init("inukuma_wip.ogg");
global.currentsong[1] = mus_loop(global.currentsong[0]);
_body_sprite = scr_marker(320, 318, spr_dogcheck_body);
_head_sprite = scr_marker(_body_sprite.x - 7, _body_sprite.y + 70, spr_dogcheck_head);
_head_sprite.depth = _body_sprite.depth - 10;
_head_siner = 0;
