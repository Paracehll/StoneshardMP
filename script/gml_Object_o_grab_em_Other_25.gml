with (owner)
    Bodypart_Damage += 25;

with (target)
    Body_Part_target = scr_choose_body_part(choose("rlegs", "legs", "rhand", "lhand"));

Body_Part_target = target.Body_Part_target;
