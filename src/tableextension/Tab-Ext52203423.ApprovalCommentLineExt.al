tableextension 52203423 "Approval Comment Line Ext" extends "Approval Comment Line"
{

    fields
    {
        // Add changes to table fields here        
    }

    var
        myInt: Integer;


    trigger OnAfterInsert()
    var
    begin
        Evaluate("Document No.", GetFilter("Document No."));
    end;
}