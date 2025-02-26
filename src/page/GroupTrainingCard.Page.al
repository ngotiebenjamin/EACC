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
                field("Group No"; Rec."Group No")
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
                field("Training Type Name"; Rec."Training Type Name")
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
                field("Training Calender"; Rec."Training Calender")
                {
                    Applicationarea = all;
                }
            }
            part(Control17; "Group Training Subform")
            {
                ApplicationArea = all;
                SubPageLink = "Group No" = FIELD("Group No");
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
                //RunObject = XMLport "Import Group Trainings";
            }
        }
    }
}

