page 52203584 "Group Trainings"
{
    CardPageID = "Group Training Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Group Training Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Group Training No"; Rec."Group Training No")
                {
                    Applicationarea = all;
                }
                field("Target Group"; Rec."Target Group")
                {
                    Applicationarea = all;
                }
                field("Training Title"; Rec."Training Title")
                {
                    Applicationarea = all;
                }
                field("Total No of Traininees"; Rec."Total No of Traininees")
                {
                    Applicationarea = all;
                }
                field(Trainer; Rec."Proposed Trainer")
                {
                    Applicationarea = all;
                }
                field("Training Mode"; Rec."Training Mode")
                {
                    Visible = false;
                }
                field("Training Type"; Rec."Training Type")
                {
                    Applicationarea = all;
                }
                field("Training Type Name"; Rec."Training Type Name")
                {
                    Applicationarea = all;
                }
                field("Training Category Name"; Rec."Training Category Name")
                {
                    Applicationarea = all;
                }
                field("Employee No";Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field(Status;Rec."Approval Status")
                {
                    Applicationarea = all;
                    Caption = 'Status';
                }
            }
        }
    }

    actions
    {
    }
}

