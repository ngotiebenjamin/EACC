page 52203558 "Employee Salary Card"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Payroll Salary Card";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee Code"; Rec."Employee Code")
                {
                    Applicationarea = all;
                }
                field("Basic Pay"; Rec."Basic Pay")
                {
                    Editable = true;
                    ApplicationArea = all;
                }
                field("Payment Mode"; Rec."Payment Mode")
                {
                    Applicationarea = all;
                }
                field("Pays NSSF"; Rec."Pays NSSF")
                {
                    Applicationarea = all;
                }
                field("Pays SHIF"; Rec."Pays SHIF")
                {
                    Applicationarea = all;
                }
                field("Pays PAYE"; Rec."Pays PAYE")
                {
                    Applicationarea = all;
                }
                field("Insurance Certificate?"; Rec."Insurance Certificate?")
                {
                    Applicationarea = all;
                }
                field("Attachment Basic Pay";Rec."Attachment Basic Pay")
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

