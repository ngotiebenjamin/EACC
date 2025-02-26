page 52203585 "Group Training Subform"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Training Group Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Group No"; Rec."Group No")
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
                field("Approved Amount"; Rec."Approved Amount")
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
                field(Institution; Rec.Institution)
                {
                    Applicationarea = all;
                }
                field(Venue; Rec.Venue)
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
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Apply)
            {
                Image = Apply;
                ApplicationArea = all;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to apply') then
                        exit;

                    Message('Training no %1 has been generated ', HrTrainingManagement.IanMakeTrainingApplicationFromGroup(rec."Group No", Rec."Employee No"));
                end;
            }
            action("Cost BreakDowm")
            {
                Image = CompareCost;
                ApplicationArea = all;
                RunObject = Page "Staging Cost Breakdown";
                RunPageLink = "Application No" = FIELD("Group No"),
                              "Employee No" = FIELD("Employee No");
            }
            action(Grants)
            {
                Image = CompareCost;
                ApplicationArea = all;
                RunObject = Page "Training Staging Grants";
                RunPageLink = "Application No" = FIELD("Group No");
            }
        }
    }

    var
        HrTrainingManagement: Codeunit "Hr Training Management";
}

