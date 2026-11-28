if (!bountyConfirmAbandon)
{
    bountyConfirmAbandon = true;
    text = (global.language == 3) ? "确认放弃" : "Confirm";
}
else
{
    var _abandon = asset_get_index("scr_bounty_revamp_commission_journal_abandon");
    
    if (_abandon != -1)
        script_execute(_abandon);
}
