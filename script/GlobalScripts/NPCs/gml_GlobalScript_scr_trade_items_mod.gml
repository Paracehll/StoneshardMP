function scr_trade_items_BP(arg0)
{
    with (arg0)
    {
        switch (other.object_index)
        {
            case o_inv_comm_wheat:
                return Wheat_BP;
            
            case o_inv_comm_coal:
                return Coal_BP;
            
            case o_inv_comm_salt:
                return Salt_BP;
            
            case o_inv_comm_timber:
                return Timber_BP;
            
            case o_inv_comm_ale:
                return Ale_BP;
            
            case o_inv_comm_wine:
                return Wine_BP;
            
            case o_inv_comm_cider:
                return Cider_BP;
        }
    }
    
    return 0;
}

function scr_trade_items_BP_Mod(arg0)
{
    with (arg0)
    {
        switch (other.object_index)
        {
            case o_inv_comm_wheat:
                return Wheat_BP_Mod;
            
            case o_inv_comm_coal:
                return Coal_BP_Mod;
            
            case o_inv_comm_salt:
                return Salt_BP_Mod;
            
            case o_inv_comm_timber:
                return Timber_BP_Mod;
            
            case o_inv_comm_ale:
                return Ale_BP_Mod;
            
            case o_inv_comm_wine:
                return Wine_BP_Mod;
            
            case o_inv_comm_cider:
                return Cider_BP_Mod;
        }
    }
    
    return 0;
}

function scr_trade_items_SP_Mod(arg0)
{
    with (arg0)
    {
        switch (other.object_index)
        {
            case o_inv_comm_wheat:
                return Wheat_SP_Mod;
            
            case o_inv_comm_coal:
                return Coal_SP_Mod;
            
            case o_inv_comm_salt:
                return Salt_SP_Mod;
            
            case o_inv_comm_timber:
                return Timber_SP_Mod;
            
            case o_inv_comm_ale:
                return Ale_SP_Mod;
            
            case o_inv_comm_wine:
                return Wine_SP_Mod;
            
            case o_inv_comm_cider:
                return Cider_SP_Mod;
        }
    }
    
    return 0;
}
