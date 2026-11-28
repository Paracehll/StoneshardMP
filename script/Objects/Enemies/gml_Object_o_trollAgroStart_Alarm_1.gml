with (o_ancientTroll)
{
    if (!ai_is_on)
    {
        if (!other.throllAltStart)
        {
            scr_skill_set_animation(8330, "start", true, false);
        }
        else
        {
            alert_snd = 583;
            scr_skill_set_animation(11547, "startAlt", true, false);
        }
    }
    
    ai_is_on = true;
    scr_agred(100);
}

with (o_player)
    in_battle = true;

scr_quest_set_progress("TrollHunt", "TrollHunt_FindTower", 1);
scr_quest_set_progress("TrollHunt", "TrollHunt_KillTroll", 0);
instance_destroy();
scr_dialogue_complete("troll_check", true);
audio_sound_gain(snd_troll_boss_eat, 0, 2000);

with (instance_create_depth(x, y, 0, o_audio_stopper))
    snd = 2103;
