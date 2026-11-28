event_inherited();

if (is_open && attack_result != "miss")
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("2haxe"))
    {
        var _count = scr_instance_in_list(5965, target.buffs, 0);
        
        if (_count >= 2)
        {
            var _hp = math_round(-5 + owner.WIL);
            
            with (owner)
                scr_restore_mp(id, (_hp * max_mp) / 100, scr_actionsLogGetName(other.id));
        }
    }
}
