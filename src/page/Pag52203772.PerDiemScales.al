page 52203772 "Per Diem Scales"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Per Diem Rates";
    DeleteAllowed = false;
    Caption = 'Staff & Commissioner Allowance Rates';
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
                field("Account No"; Rec."Account No")
                {
                    Applicationarea = all;
                }
                field(Taxable; rec.Taxable)
                {
                    Applicationarea = all;
                }
                field("Tax Relief"; Rec."Tax Relief")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field("Daily Rate"; Rec."Daily Rate")
                {
                    Applicationarea = all;
                }
                field(Editable; Rec.Editable)
                {
                    Applicationarea = all;
                }
                field("AHL Deductable"; Rec."AHL Deductable")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Tax Code"; Rec."Tax Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Is Overseas"; Rec."Is Overseas")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = all;
                }

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Allowance Deduction Setup")
            {
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                Caption = 'Allowance Deduction Setup';
                Image = Action;
                RunObject = Page "Allowance Deduction Setup";
                RunPageLink = Allowance = field("Transaction Code");
            }
        }
    }
}

