function scr_effect_replace()
{
    var _object = object_index;
    var _id = id;
    
    with (target)
    {
        switch (_object)
        {
            case 5926:
                with (scr_instance_exists_in_list(5928))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5932))
                    instance_destroy();
                
                break;
            
            case 5952:
            case 5953:
                var _duration_step = (_object == 5952) ? 10 : 5;
                
                with (scr_instance_exists_in_list(5912))
                {
                    duration += math_round(_id.duration / _duration_step);
                    instance_destroy(_id);
                }
                
                break;
            
            case 5912:
                with (scr_instance_exists_in_list(5928))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5932))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(4934))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(9587))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5913))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5952))
                {
                    _id.duration += math_round(duration / 10);
                    instance_destroy();
                }
                
                with (scr_instance_exists_in_list(5953))
                {
                    _id.duration += math_round(duration / 5);
                    instance_destroy();
                }
                
                break;
            
            case 5928:
                with (scr_instance_exists_in_list(5926))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5912))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5932))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5913))
                    instance_destroy();
                
                break;
            
            case 5932:
                with (scr_instance_exists_in_list(5926))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5912))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(4934))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(9587))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5913))
                    instance_destroy();
                
                break;
            
            case 4934:
                with (scr_instance_exists_in_list(5912))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5932))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5913))
                    instance_destroy();
                
                break;
            
            case 9587:
                with (scr_instance_exists_in_list(5912))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5932))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5913))
                    instance_destroy();
                
                break;
            
            case 5913:
                with (scr_instance_exists_in_list(5912))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5928))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(5932))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(4934))
                    instance_destroy();
                
                with (scr_instance_exists_in_list(9587))
                    instance_destroy();
                
                break;
        }
    }
}
