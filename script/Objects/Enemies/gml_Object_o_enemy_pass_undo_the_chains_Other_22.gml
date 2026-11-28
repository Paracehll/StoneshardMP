event_inherited();
var _skill = id;

with (owner)
{
    if (ArmorDurability <= 0 && HP >= 1)
    {
        with (scr_animationCreate(xx, yy, 16775, depth, true, true, false))
        {
            image_xscale = other.image_xscale;
            scr_set_lt(16690);
            
            if (!audio_is_playing(snd_proselyte_chainbound_undothechains))
                scr_audio_play_at(2241);
        }
        
        with (scr_instance_exists_in_list(5204))
            can_save = false;
        
        saveSelfBuffs(_skill.buff_list);
        _skill.HP = HP;
        scr_unitRenderHiddenUpdate(id, true);
        Unbreakable = true;
        ai_is_on = false;
        scr_skill_set_alarm(7, 19, _skill, 0);
        scr_skill_set_alarm(6, 35, _skill, 1);
    }
    
    if (Unbreakable && HP < 1)
        HP = 1;
}
