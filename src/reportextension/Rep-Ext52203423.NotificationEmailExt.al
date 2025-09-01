reportextension 52203423 "Notification Email Ext" extends "Notification Email"
{
    dataset
    {
        modify(Integer)
        {
            trigger OnAfterAfterGetRecord()
            begin
       
            end;
        }
    }
}
