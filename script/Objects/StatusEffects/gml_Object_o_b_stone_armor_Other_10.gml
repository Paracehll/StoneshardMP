event_inherited();

if (owner.xx == owner.draw_x && owner.yy == owner.draw_y)
    scr_skill_call_passive(6536, owner);

with (effect_id)
    duration = max(1, other.duration - 1);
