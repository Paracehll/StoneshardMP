event_inherited();

if (save_counter == 0)
{
    var _murk_exist = false;
    
    with (o_murk_walk)
    {
        if (owner == other.id)
            _murk_exist = true;
    }
    
    save_counter = 6;
    scr_effect_create(6900, 6, attacker, owner);
    
    if (!_murk_exist)
    {
        with (owner)
        {
            skill = "Murkwalk";
            var _spell_id = scr_cast_spell(841, other.attacker, id, 0, x, y, false, other.name);
            
            with (_spell_id)
                teleport_to_target = true;
        }
    }
}
