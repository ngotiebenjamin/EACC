page 52203727 "New Contract Card"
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
                    LookupPageID = "Employee List All";
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
            }
            part(Control6; "New Contract Lines")
            {
                Editable = PageEditable;
                ApplicationArea = all;
                SubPageLink = "Employee No" = FIELD("Employee No"),
                              "Change No" = FIELD("No.");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Create Contract")
            {
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    //TESTFIELD("Approval Status","Approval Status"::New);
                    if not Confirm('Are you sure you want to create contract?') then
                        exit;

                    ChangeRequestManagement.IanCreateNewEmployeeContract(Rec);
                    Rec.Status := Rec.Status::Executed;
                    CurrPage.Close();
                end;
            }
            action("Cancel Approval Request")
            {
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin
                    Rec.TestField("Approval Status", Rec."Approval Status"::"Pending Approval");
                    if not Confirm('Are you sure you want to cancel approval request?') then
                        exit;

                    if ApprovalsMgmt.CheckEmployeeChangeRequestApprovalPossible(Rec) then
                        ApprovalsMgmt.OnCancelEmployeeChangeRequestApprovalRequest(Rec);
                    CurrPage.Close();
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IanControlPageAppearance
    end;

    trigger OnAfterGetRecord()
    begin
        IanControlPageAppearance
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Nature of Change" := Rec."Nature of Change"::"New Contract";
    end;

    trigger OnOpenPage()
    begin
        IanControlPageAppearance
    end;

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt. Ext";
        ChangeRequestManagement: Codeunit "Change Request Management";
        PageEditable: Boolean;

    local procedure IanControlPageAppearance()
    begin
       // if Rec.Status in [Rec.Status::New] then
            PageEditable := true
       /// else
        //    PageEditable := false
    end;
}

