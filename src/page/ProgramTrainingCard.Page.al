page 52203798 "Program Training Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Program Training Header";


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
                field(Requester; Rec.Requester)
                {
                    Applicationarea = all;
                }
                field("Requester Name"; Rec."Requester Name")
                {
                    Applicationarea = all;
                }
                field("Target Group"; Rec."Target Group")
                {
                    Applicationarea = all;
                }
                field("Total No of Traininees"; Rec."Total No of Traininees")
                {
                    Applicationarea = all;
                }
                field(Trainer; Rec.Trainer)
                {
                    Applicationarea = all;
                }
                field("Nature of training"; Rec."Nature of training")
                {
                    Applicationarea = all;
                }
                field("Training Type"; Rec."Training Type")
                {
                    Applicationarea = all;
                }
                field("Training Category"; Rec."Training Category")
                {
                    Applicationarea = all;
                }
                field("Training Need"; Rec."Training Need")
                {
                    Applicationarea = all;
                }
                field("Training Need Description"; Rec."Training Need Description")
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
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Training Calender"; Rec."Training Calender")
                {
                    Applicationarea = all;
                }
            }
            part(Control17; "Program Training Subform")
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
            action("Import Approved Employees")
            {
                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                //RunObject = XMLport "Import Program Wide Trainings";
                Visible = false;
            }
            action(Apply)
            {
                Image = Apply;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to apply') then
                        exit;

                    Message('Training no %1 has been generated ', HrTrainingManagement.IanMakeTrainingApplicationFromProgram(Rec."Group Training No", Rec.Requester));
                end;
            }
            action("Cost BreakDowm")
            {
                Image = CompareCost;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Staging Cost Breakdown";
                RunPageLink = "Application No" = FIELD("Group Training No"),
                              "Employee No" = FIELD(Requester);
            }
        }
    }

    var
        HrTrainingManagement: Codeunit "Hr Training Management";
}

