page 52203954 "Leave Statistics List"
{
    ApplicationArea = All;
    Caption = 'Leave Statistics List';
    PageType = List;
    SourceTable = Employee;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                   field("Allocated Leave Days"; Rec."Allocated Leave Days")
            {
                Applicationarea = all;
            }
            field("Reimbursed Leave Days"; Rec."Reimbursed Leave Days")
            {
                Applicationarea = all;
            }
            field("Total Leave Days Taken"; Rec."Total Leave Days Taken")
            {
                Applicationarea = all;
            }
            field("Earned Leave Days"; Rec."Earned Leave Days")
            {
                Applicationarea = all;
            }
            field("Annual Leave Balance"; Rec."Annual Leave Balance")
            {
                Applicationarea = all;
            }
            field("Martenity Leave Balance"; Rec."Martenity Leave Balance")
            {
                Applicationarea = all;
            }
            field("Study Leave Balance"; Rec."Study Leave Balance")
            {
                Applicationarea = all;
            }
            field("Partenity Leave Balance"; Rec."Partenity Leave Balance")
            {
                Applicationarea = all;
            }
            field("Compasionate Leave Balance"; Rec."Compasionate Leave Balance")
            {
                Applicationarea = all;
            }
             field("Balance Brought Forward";Rec."Leave Balance Brought Forward")
            {
                Applicationarea = all;
            }
            field("Sick Leave Balance"; Rec."Sick Leave Balance")
            {
                Applicationarea = all;
            }
            field("No."; Rec."No.")
            {
                Applicationarea = all;
            }
            }
        }
    }
}
