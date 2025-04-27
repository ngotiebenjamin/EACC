page 52203585 "Group Training Subform"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Training Group Lines";

    layout
    {
        area(content)
        {
            field("No. of Nominees"; Rec."No. of Nominees")
            {
                Applicationarea = all;
                Caption = 'No. of Nominees';
            }
            repeater(Group)
            {
                field("Group Training No"; Rec."Group Training No")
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
                    Visible = false;
                }
                field(Trainer; Rec.Trainer)
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field("Training Mode"; Rec."Training Mode")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field("Training Type"; Rec."Training Type")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field("Training Category"; Rec."Training Category")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field("Training Need"; Rec."Training Need")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field(Institution; Rec.Institution)
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field(Venue; Rec.Venue)
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field("Expected Start Date"; Rec."Expected Start Date")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field("Expected End Date"; Rec."Expected End Date")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
           
           
        }
    }

    var
        HrTrainingManagement: Codeunit "Hr Training Management";
}

