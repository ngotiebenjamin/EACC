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
                field("Group No"; Rec."Group No")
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
                field(Trainer; Rec.Trainer)
                {
                    Applicationarea = all;
                }
                field("Nature of training"; Rec."Nature of training")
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
            }
        }
    }

    actions
    {
    }
}

