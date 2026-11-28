event_inherited();

if (buff_snd != -4)
{
    if (audio_is_playing(buff_snd))
        audio_stop_sound(buff_snd);
    
    with (target)
        scr_audio_play_at(other.buff_snd, 260);
}

duration = math_round(duration);

if (instance_exists(owner))
{
    if (is_player(owner))
    {
        LVL = scr_atr("LVL");
        WIL = scr_atr("WIL");
        STR = scr_atr("STR");
        PRC = scr_atr("PRC");
        VIT = scr_atr("Vitality");
        AGL = scr_atr("AGL");
    }
    else if (object_is_ancestor(owner.object_index, o_enemy))
    {
        with (owner)
        {
            other.LVL = LVL;
            other.WIL = WIL;
            other.STR = STR;
            other.PRC = PRC;
            other.VIT = Vitality;
        }
    }
    
    Magic_Power = owner.Magic_Power;
    Bodypart_Damage = owner.Bodypart_Damage;
    
    if (owner == target || (is_player(owner) && is_player(target)))
    {
        Magic_Power = 100;
        Bodypart_Damage = 100;
    }
}
