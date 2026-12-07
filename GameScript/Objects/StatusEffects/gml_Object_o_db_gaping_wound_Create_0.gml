event_inherited();
scr_buff_atr();
buff_snd = -4;
target_hp = 0;
hpres = 0;
can_work = true;

do_bleed = function()
{
    if (can_work)
    {
        can_work = false;
        
        with (target)
        {
            var _id = id;
            
            with (o_db_bleed_parent)
            {
                if (target.id == _id)
                {
                    duration++;
                    event_user(0);
                }
            }
        }
    }
};
