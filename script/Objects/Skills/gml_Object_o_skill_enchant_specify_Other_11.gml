if (interact_id == -4)
    interact_id = instance_position(global.guiMouseX, global.guiMouseY, o_inv_slot);

var _success = false;

with (interact_id)
{
    if (image_alpha == 1)
    {
        if (!other.do_extra_enchantment)
        {
            gml_Script_scr_mod_enchant_generation(other.enchant_key);
        }
        else
        {
            var _key = ds_map_find_value(data, "key");
            gml_Script_scr_mod_enchant_generation(_key, other.enchant_key);
        }
        
        if (inmouse)
        {
            scr_guiInteractiveEventPerform(id, 1);
            scr_guiInteractiveEventPerform(id, 0);
        }
        
        _success = true;
    }
}

if (_success)
{
    with (parent)
    {
        sh_diss = 200;
        event_user(15);
    }
    
    audio_play_sound(snd_gui_identification, 4, 0);
    event_user(0);
}

interact_id = -4;
