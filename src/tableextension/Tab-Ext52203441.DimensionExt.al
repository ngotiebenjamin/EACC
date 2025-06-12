tableextension 52203441 "Dimension Ext" extends Dimension
{
    fields
    {
       modify(Blocked)
        {
            Caption = 'Deactivated';
            ToolTip = 'Indicates whether the dimension is deactivated.';
        }
    }
}
