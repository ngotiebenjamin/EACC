page 52203494 "Contract Renewal Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Employee Change Request";
    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = PageEditable;
                field("No."; Rec."No.")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Approval Entries"; Rec."Approval Entries")
                {
                    Applicationarea = all;
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    Applicationarea = all;
                }
            }
            part(Control6; "Contract Change Lines")
            {
                Editable = PageEditable;
                ApplicationArea = all;
                SubPageLink = "Change No" = FIELD("No."),
                              "Employee No" = FIELD("Employee No");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Send Approval Request")
            {
                Image = SendApprovalRequest;

                trigger OnAction()
                begin
                    Rec.TestField("Approval Status", Rec."Approval Status"::New);
                    if not Confirm('Are you sure you want to send it for approval?') then
                        exit;


                    ContractChangeLines.Reset();
                    ContractChangeLines.SetRange("Employee No", Rec."Employee No");
                    ContractChangeLines.SetRange("Change No", Rec."No.");
                    ContractChangeLines.SetRange(Status, ContractChangeLines.Status::New);
                    if ContractChangeLines.FindFirst() then begin
                        NewEmployeeDonors.Reset();
                        NewEmployeeDonors.SetRange("Employee No", Rec."Employee No");
                        NewEmployeeDonors.SetRange("Contract Code", ContractChangeLines."Contract Code");
                        NewEmployeeDonors.SetFilter(Percentage, '=%1', 100);
                        NewEmployeeDonors.SetRange("Contract Line No", ContractChangeLines."Line No");
                        if NewEmployeeDonors.FindFirst() then begin
                            if Donors.Get(NewEmployeeDonors."Donor Code") then
                                if Donors."Grant End Date" < ContractChangeLines."Contract End Date" then
                                    Error('The selected grant [%1] will end on [%2]', Donors."Donor Name", Donors."Grant End Date");
                        end;
                    end;
                    if ApprovalsMgmtCust.CheckEmployeeChangeRequestApprovalPossible(Rec) then
                        ApprovalsMgmtcust.OnSendEmployeeChangeRequestForApproval(Rec);
                    CurrPage.Close();
                end;
            }
            action("Cancel Approval Request")
            {
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField("Approval Status", Rec."Approval Status"::"Pending Approval");
                    if not Confirm('Are you sure you want to cancel approval request?') then
                        exit;

                    if ApprovalsMgmtCust.CheckEmployeeChangeRequestApprovalPossible(Rec) then
                        ApprovalsMgmtCust.OnCancelEmployeeChangeRequestApprovalRequest(Rec);
                    CurrPage.Close();
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IanControlPageAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        IanControlPageAppearance;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        rec."Nature of Change" := Rec."Nature of Change"::"Contract Renewal";
    end;

    trigger OnOpenPage()
    begin
        IanControlPageAppearance;
    end;

    var
        ApprovalsMgmtCust: Codeunit "Approvals Mgmt. Ext";
        PageEditable: Boolean;
        IanSoftFactory: Codeunit IanSoftFactory;
        ChangeRequestManagement: Codeunit "Change Request Management";
        NewEmployeeDonors: Record "New Employee Donors";
        ContractChangeLines: Record "Contract Change Lines";
        Donors: Record "Donor List";
        ContractEndDate: Date;

    local procedure IanControlPageAppearance()
    begin
        if not IanSoftFactory.IanIsWebServiceUser(UserId) then
            PageEditable := true
        else
            PageEditable := false;
    end;
}

