event_inherited();

with (target)
{
    ds_list_delete(lock_turn, 0);
    ds_list_delete(lock_spells, 0);
    ds_list_delete(lock_skills, 0);
    ds_list_delete(lock_attack, 0);
    
    if (other.save_counter < 25)
    {
        scr_temp_effect_update(other.object_index, id, "Armor_Piercing", 20, 15, 3);
        scr_temp_effect_update(other.object_index, id, "Weapon_Damage", 15, 15, 3);
        
        with (instance_create_depth(x, y, 0, o_dig_out))
        {
            owner = other.id;
            target = other.target;
            event_perform(ev_alarm, 10);
        }
    }
    else
    {
        scr_skill_set_animation(14857, "digout_break", 1, 0);
        scr_audio_play_at(2264);
    }
}
