page 52203961 "Allowance Request Subform"
{
     PageType = ListPart;
    SourceTable = "Request Lines";
    DeleteAllowed =false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("PD Transaction Code"; Rec."PD Transaction Code")
                {
                    ApplicationArea = All;
                    Caption = 'Transaction Code';

                    trigger OnValidate()
                    begin
                        FnEditRate(Rec."Request No", Rec."Line No");
                    end;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field(Description; Rec.Description)
                {

                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        FnEditRate(Rec."Request No", Rec."Line No");
                    end;
                }
               
                field("Daily Rate"; Rec."Daily Rate")
                {
                    Editable = EditableRate;
                    ApplicationArea = all;
                }
                field("Payroll Scale"; Rec."Payroll Scale")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("No Days"; Rec."No Days")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        FnEditRate(Rec."Request No", Rec."Line No");
                    end;
                }
                field("Daily Tax Relief"; Rec."Daily Tax Relief")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Tax Relief"; Rec."Tax Relief")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Taxable Amount"; Rec."Taxable Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Tax Code"; Rec."Tax Code")
                {
                    ApplicationArea = All;
                    //Editable = false;
                    Visible = false;
                }
                field("Tax Percentage"; Rec."Tax Percentage")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                
                field("AHL Amount"; Rec."AHL Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Net Allowance Amount"; Rec."Net Allowance Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Budgeted Amount"; Rec."Budgeted Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                    visible = false;
                }
                field("Commited Amount"; Rec."Commited Amount")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Total Expenditure"; Rec."Total Expenditure")
                {
                    ApplicationArea = All;
                    Editable = false;
                    visible = false;
                }
                field("Available Amount"; Rec."Available Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                    visible = false;
                }
                field(Unbudgeted; Rec.Unbudgeted)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
            }
        }
    }
    actions{
        area(processing)
        {
            group(Del)
            {
                Caption = 'Delete';
                action(Delete)
                {
                    ApplicationArea = All;
                    Caption = 'Delete';
                    Image = Delete;
                    ToolTip = 'Delete the selected record.';
                    trigger OnAction()
                    var
                        RequestHeader: Record "Request Header";
                    begin
                        RequestHeader.Get(Rec."Request No");
                        if RequestHeader.Status <> RequestHeader.Status::New then
                            Error('You can only delete request lines from a request that is in New status.');
                        Rec.DeleteRequestLine(Rec);
                    end;
                }
            }
            group("Related")
            {
            action("Allowance Related Transactions")
            {
                ApplicationArea = All;
                Caption = 'Allowance Related Transactions';
                RunObject = Page "Allowance Deductions";
                RunPageLink = "Request No." = field("Request No"),"PD Transaction Code" = field("PD Transaction Code"),"Employee No" = field("Employee No");
            }
        }
            group(Print)
            {
                Caption = 'Print';
                action("Allowance Request")
                {
                    ApplicationArea = All;
                    Caption = 'Payslip';
                    Image = Print;
                    ToolTip = 'Print the allowance request.';
                    trigger OnAction()
                    var

                        Emp: Record Employee;
                        PerdayPayslip: Report "Per Day Payslip";
                        RequestHeader: Record "Request Header";
                    begin
                        RequestHeader.Get(Rec."Request No");
                        if Rec."Request No" = '' then
                            Error('Please select a request to print.');

                        // Set filters on Employee record before passing to report
                        Emp.Reset();
                        Emp.SetRange("No.", Rec."Employee No");
                        Emp.SetRange("Pay Period Filter", RequestHeader."Payroll Period");
                        if Emp.FindFirst() then begin
                            PerdayPayslip.SetTableView(Emp);
                            PerdayPayslip.InitPayslip(RequestHeader."Payroll Period");
                            PerdayPayslip.Run();
                        end else
                            Error('Employee %1 not found.', Rec."Employee No");
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        FnEditRate(Rec."Request No", Rec."Line No");
    end;

    trigger OnOpenPage()
    begin
        FnEditRate(Rec."Request No", Rec."Line No");
    end;

    var
        FromImprestEditable: Boolean;
        EditableRate: Boolean;
        RequestLine: Record "Request Lines";

    local procedure IanControlAppearance()
    begin
        if Rec.Surrender then begin
            FromImprestEditable := false;
        end;
    end;

    local procedure FnEditRate(RecNo: Code[20]; RecLineNo: Integer)
    begin
        EditableRate := false;
        RequestLine.Reset;
        RequestLine.SetRange("Request No", RecNo);
        RequestLine.SetRange("Line No", RecLineNo);
        RequestLine.SetRange("Allow Edit", true);
        if RequestLine.FindFirst then
            EditableRate := true;
    end;
}

