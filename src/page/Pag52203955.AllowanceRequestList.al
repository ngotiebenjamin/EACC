page 52203955 "Allowance Request List"
{
    CardPageID = "Allowance Request Card";
    PageType = List;
    Caption = 'Allowance Payments';
    SourceTable = "Request Header";
    SourceTableView = WHERE("Request Type" = CONST("Staff_Board Allowance"),
                            Status = CONST(New),
                            Posted = CONST(false));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                }
                field(Purpose; Rec.Purpose)
                {
                    ApplicationArea = All;
                }
                field("Payroll Period"; Rec."Payroll Period")
                {
                    ApplicationArea = All;
                }
                field("Gross Allowance"; Rec."Gross Allowance")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin

        if StrMenu(Text0001, 1, 'Who are you requesting for?') = 1 then
            Rec."Request For" := Rec."Request For"::Self
        else
            Rec."Request For" := Rec."Request For"::Other;
    end;

    var
        Text0001: Label 'Self,Other';
}

