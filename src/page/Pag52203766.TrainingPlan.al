page 52203766 "Training Plan"
{
    ApplicationArea = All;
    Caption = 'Training Plan';
    PageType = Card;
    SourceTable = "Training plan";
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                   field("Calender Code"; Rec."Calender Code")
                {
                    ToolTip = 'Specifies the value of the Calender Code field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Calender End Date"; Rec."Calender End Date")
                {
                    ToolTip = 'Specifies the value of the Calender End Date field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Calender Start Date"; Rec."Calender Start Date")
                {
                    ToolTip = 'Specifies the value of the Calender Start Date field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    ToolTip = 'Specifies the value of the Total Cost field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Approval Status";Rec."Approval Status")
                {
                    ToolTip = 'Specifies the value of the Approval Status field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Approver;Rec.Approver)
                {
                    ToolTip = 'Specifies the value of the Approver field.', Comment = '%';
                    ApplicationArea = All;
                }
            }
            part("Training Plan Lines";"Training Plan Line")
            {
                Caption = 'Training Plan Lines';
                SubPageLink = "Training Calender" = field("Calender Code"),Status=filter(New);
                UpdatePropagation = Both;

            }
        }
    }
    actions{
        area(Processing)
        {
            action("Request Approval")
            {
                ApplicationArea = All;
                Caption = 'Request Approval';
                Image = Approve;
                Visible = RequestApprovalVisible;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    IsHandled: Boolean;
                begin
                    IsHandled := false;
                 
                    RequestApprovalVisible := false;
                    TrainingManagement.SendTrainingPlanForApproval(Rec);
                end;
            }
            action(Approve)
            {
                ApplicationArea = All;
                Caption = 'Approve';
                Image = Approve;
                Visible = ApproveVisible;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    IsHandled: Boolean;
                begin
                    IsHandled := false;
                    ApproveVisible := false;
                    TrainingManagement.ApproveTrainingPlan(Rec."Calender Code");
                end;
            }
            action(Reject)
            {
                ApplicationArea = All;
                Caption = 'Reject';
                Image = Reject;
                Visible = RejectVisible;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    IsHandled: Boolean;
                begin
                    IsHandled := false;
                    RejectVisible := false;
                    TrainingManagement.RejectTrainingPlan(Rec."Calender Code");
                end;
            }
        }
    }

    var
    TrainingManagement: Codeunit "Hr Training Management";
    RequestApprovalVisible:Boolean;
    ApproveVisible: Boolean;
    RejectVisible: Boolean;
    trigger OnOpenPage()
    begin
        SetcontrolVisibility();
    end;
    // trigger OnAfterGetCurrRecord()
    // begin
    //     SetcontrolVisibility();
    // end;
    trigger OnAfterGetRecord()
    begin
        SetcontrolVisibility();
    end;

    local Procedure SetcontrolVisibility()
    var
    begin
        RequestApprovalVisible := false;
        ApproveVisible := false;
        RejectVisible := false;

        if Rec."Approval Status" = Rec."Approval Status"::" " then
            RequestApprovalVisible := true
        else if Rec."Approval Status" = Rec."Approval Status"::CEO then begin
             ApproveVisible := true;
                RejectVisible := true;
        end
           
        else if Rec."Approval Status" = Rec."Approval Status"::HR then begin
            ApproveVisible := true;
            RejectVisible := true;
        end;
    end;
}
