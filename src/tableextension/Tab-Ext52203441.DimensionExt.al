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
    trigger OnDelete()
    var
    begin
        error('You cannot delete a dimension. If it is no longer in use, you can deactivate it.');
    end;
}
