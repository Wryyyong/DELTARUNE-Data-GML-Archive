var mushrooms = findsprite(spr_facade_diner_stool);
mushnpc = scr_makenpc_fromasset(mushrooms);
mushnpc.issolid = true;
mushnpc.marker.image_blend = c_white;
scr_setnpclogic(mushnpc, {}, scr_mushroomstack_biteprompt, scr_mushroomstack_biteresolution);
