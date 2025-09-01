tableextension 52203443 "Employee Relatives Ext" extends "Employee Relative"
{
    fields
    {
        // Add changes to table fields here
        field(70007; Priority; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Main,Alternate;
            OptionCaption = 'Main,Alternate';
        }
    }
    
    keys
    {
        // Add changes to keys here
    }
    
    fieldgroups
    {
        // Add changes to field groups here
    }
    
    var
        myInt: Integer;
}