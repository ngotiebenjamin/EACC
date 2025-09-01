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
                field(Blocked; Rec.Blocked)
                {
                    Applicationarea = all;
                }
                field("Exclude From Voucher"; Rec."Exclude From Voucher")
                {
                    ApplicationArea = All;
                }
                field("Journal Parent Code"; Rec."Journal Parent Code")
                {
                    ApplicationArea = All;
                }
                field("P10 Allowance Type"; Rec."P10 Allowance Type")
                {
                    ApplicationArea = all;
                }
                field("Sacco Interest"; Rec."Sacco Interest")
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
            action("Remove UnWanted Interest")
            {
                ApplicationArea = all;
                Image = UpdateDescription;
                RunObject = report "Remove UnWanted Interest";
            }
            action("Update P10 Details")
            {
                ApplicationArea = all;
                Image = UpdateDescription;
                RunObject = report "Update Period Transactions";
            }
            action("Update P10 GPAY Details")
            {
                ApplicationArea = all;
                Image = Revenue;
                trigger OnAction()
                var
                    Payrolltransactions: Record "Payroll Period Transaction";
                begin
                    Payrolltransactions.SetRange("Transaction Code", 'GPAY');
                    if Payrolltransactions.FindFirst() then
                        repeat
                            Payrolltransactions."P10 Allowance Type" := Payrolltransactions."P10 Allowance Type"::"Gross Pay";
                            Payrolltransactions.Modify();
                        until Payrolltransactions.Next() = 0;
                    Message('Updated');
                end;
            }
            action("Update P10 MORG-RL Details")
            {
                ApplicationArea = all;
                Image = Revenue;
                trigger OnAction()
                var
                    Payrolltransactions: Record "Payroll Period Transaction";
                begin
                    Payrolltransactions.SetRange("Transaction Code", 'MORG-RL');
                    if Payrolltransactions.FindFirst() then
                        repeat
                            Payrolltransactions."P10 Allowance Type" := Payrolltransactions."P10 Allowance Type"::"Mortgage Interest";
                            Payrolltransactions.Modify();
                        until Payrolltransactions.Next() = 0;
                    Message('Updated');
                end;
            }
            action("Update P10 INSR Details")
            {
                ApplicationArea = all;
                Image = Revenue;
                trigger OnAction()
                var
                    Payrolltransactions: Record "Payroll Period Transaction";
                begin
                    Payrolltransactions.SetRange("Transaction Code", 'INSR');
                    if Payrolltransactions.FindFirst() then
                        repeat
                            Payrolltransactions."P10 Allowance Type" := Payrolltransactions."P10 Allowance Type"::"Insurance Relief";
                            Payrolltransactions.Modify();
                        until Payrolltransactions.Next() = 0;
                    Message('Updated');
                end;
            }
            action("Update P10 PAYE GRAT Details")
            {
                ApplicationArea = all;
                Image = Revenue;
                trigger OnAction()
                var
                    Payrolltransactions: Record "Payroll Period Transaction";
                begin
                    Payrolltransactions.SetRange("Transaction Code", 'ED3232');
                    if Payrolltransactions.FindFirst() then
                        repeat
                            Payrolltransactions."P10 Allowance Type" := Payrolltransactions."P10 Allowance Type"::PAYE;
                            Payrolltransactions.Modify();
                        until Payrolltransactions.Next() = 0;
                    Message('Updated');
                end;
            }
        }
    }
}

