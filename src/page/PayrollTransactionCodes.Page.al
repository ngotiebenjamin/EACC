page 52203771 "Payroll Transaction Codes"
{
    CardPageID = "Payroll Transaction Code Card";
    DeleteAllowed = false;
    //Editable = false;
    InsertAllowed = false;
   // ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Payroll Transaction Code";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Transaction Code"; Rec."Transaction Code")
                {
                    Applicationarea = all;
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                    Applicationarea = all;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    Applicationarea = all;
                }
                field(Taxable; Rec.Taxable)
                {
                    Applicationarea = all;
                }
                field("Is Formula"; Rec."Is Formula")
                {
                    Applicationarea = all;
                }
                field(Formula; Rec.Formula)
                {
                    Applicationarea = all;
                }
                field("GL Account"; Rec."GL Account")
                {
                    Applicationarea = all;
                }
                field(Blocked;Rec.Blocked)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }
}

