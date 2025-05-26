page 52203583 "Group Training Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Group Training Header";


    layout
    {
        area(content)
        {
            group(General)
            {
                field("Group Training No"; Rec."Group Training No")
                {
                    Applicationarea = all;
                }
                field("Employee No";Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field(Supervisor;Rec.Supervisor)
                {
                    Applicationarea = all;
                }
                field(HRO;Rec.HRO)
                {
                    Applicationarea = all;
                }
                field("Status"; Rec.Status)
                {
                    Applicationarea = all;
                    Caption = 'Status';
                }
                
                field("Target Group"; Rec."Target Group")
                {
                    Applicationarea = all;
                }
                field("Total No of Traininees"; Rec."Total No of Traininees")
                {
                    Visible = false;
                    Applicationarea = all;
                }

                field("Training Type"; Rec."Training Type")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field("Training Type Name"; Rec."Training Type Name")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field("Training Source"; Rec."Training Source")
                {
                    Applicationarea = all;
                }
                field("Training Category"; Rec."Training Category")
                {
                    Applicationarea = all;
                }
                field("Training Category Name"; Rec."Training Category Name")
                {
                    Applicationarea = all;
                }
                field("Training Need"; Rec."Training Need")
                {
                    Applicationarea = all;
                }
                field("Training Title"; Rec."Training Title")
                {
                    Applicationarea = all;
                }
                field("Training Objective"; Rec."Training Objective")
                {
                    Applicationarea = all;
                }
                field("Proposed Trainer"; Rec."Proposed Trainer")
                {
                    Applicationarea = all;
                }
                field("Trainer Name"; Rec."Trainer Name")
                {
                    Applicationarea = all;
                }
                field(Sponsorship; Rec.Sponsorship)
                {
                    Applicationarea = all;
                }
                field("Training Mode"; Rec."Training Mode")
                {
                    Applicationarea = all;
                }
                field("Expected Start Date"; Rec."Expected Start Date")
                {
                    Applicationarea = all;
                }
                field("Expected End Date"; Rec."Expected End Date")
                {
                    Applicationarea = all;
                }
                field(Institution; Rec.Institution)
                {
                    Applicationarea = all;
                }
                field(Venue; Rec.Venue)
                {
                    Applicationarea = all;
                }
                field("Training Calender"; Rec."Training Calender")
                {
                    Applicationarea = all;
                }
                field("Supervisor Comment";Rec."Supervisor Comment")
                {
                    Applicationarea = all;
                }
                field("HRO Comment";Rec."HR Comment")
                {
                    Applicationarea = all;
                }
            }
            part(TrainingNeedCost; "Training Need Cost")
            {
                Caption = 'Cost breakdown per employee';
                ApplicationArea = all;
                SubPageLink = "Need No." = FIELD("Group Training No");
            }
            part(GroupTrainingSubform; "Group Training Subform")
            {
                ApplicationArea = all;
                SubPageLink = "Group Training No" = FIELD("Group Training No");
            }

        }
    }

    actions
    {

        area(Navigation)
        {
            action("Traning Cost")
            {
                Applicationarea = all;
                Image = Cost;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Training Need Cost";
                RunPageLink = "Need No." = FIELD("Group Training No");
            }
            action("Import Approved Employees")
            {
                Visible = false;
                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                //RunObject = XMLport "Import Group Trainings";
            }

            action("Request Approval")
            {
                Applicationarea = all;
                Caption = 'Request Approval';
                Image = SendTo;
                Visible = SendApprovalVisible;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::New then begin
                        TrainingManagement.RequestGroupTrainingApproval(Rec);
                    end else
                        Message('You can only request approval for new training needs.');
                end;
            }
            action(Approve)
            {
                Applicationarea = all;
                Caption = 'Approve';
                Image = Approve;
                Visible = ApproveVisible;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::"Pending Approval" then begin
                        TrainingManagement.ApproveGroupTrainingNeed(Rec);
                    end else
                        Message('You can only approve training needs that are pending approval.');
                end;
            }
            action(Reject)
            {
                Applicationarea = all;
                Caption = 'Reject';
                Image = Reject;
                Visible = RejectVisible;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::"Pending Approval" then begin
                        TrainingManagement.RejectGroupTrainingNeed(Rec."Group Training No");
                    end else
                        Message('You can only reject training needs that are pending approval.');
                end;
            }
        }
    }
    var
        TrainingManagement: Codeunit "Hr Training Management";
        SendApprovalVisible: Boolean;
        ApproveVisible: Boolean;
        RejectVisible: Boolean;

    trigger OnOpenPage()
    begin
        SetControlVisibility();
    end;
    // trigger OnAfterGetCurrRecord()
    // begin
    //     SetControlVisibility();
    // end;
    trigger OnAfterGetRecord()
    begin
        SetControlVisibility();
    end;

    local Procedure SetControlVisibility()
    begin
        SendApprovalVisible := false;
        ApproveVisible := false;
        RejectVisible := false;

        if Rec.Status = Rec.Status::New then
            SendApprovalVisible := true;
        if Rec.Status = Rec.Status::"Pending Approval" then begin
            ApproveVisible := true;
            RejectVisible := true;
        end;
        if Rec.Status = Rec.Status::Approved then begin
            CurrPage.Editable(false);
        end;
    end;
}

