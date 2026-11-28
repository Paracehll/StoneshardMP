event_inherited();

with (owner)
{
    skill = "Murkwalk";
    var _spell_id = scr_cast_spell(841, other.target, id, 0, x, y, false, other.name);
    
    with (_spell_id)
        distance = choose(2, 3);
    
    scr_effect_create(1243, 3, id, id);
}
