switch (guiInteractiveState)
{
    case 2:
        with (guiParent)
        {
            page_number += other.k;
            event_user(0);
        }
        
        audio_play_sound(choose(snd_page_turn_1, snd_page_turn_2, snd_page_turn_3, snd_page_turn_4), 4, 0);
        break;
}
