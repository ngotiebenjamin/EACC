tableextension 52203439 "G/L Budget Name Ext" extends "G/L Budget Name"
{
    fields
    {
        field(52203423; "Start Date"; Date)
        {
            Caption = 'Start Date';
            
        }
        field(52203424; "End Date"; Date)
        {
            Caption = 'End Date';
            trigger OnValidate()
            begin
                if "Start Date" > "End Date" then
                    Error('End Date must be greater than or equal to Start Date.');
            end;
            
        }
    }
}
