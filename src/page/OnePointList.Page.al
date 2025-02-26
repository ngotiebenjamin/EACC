page 52203746 "One Point List"
{
    Caption = 'One Point List';
    CardPageID = "One Point Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    RefreshOnActivate = true;
    SourceTable = "One Point Header";
    SourceTableView = WHERE(Status = FILTER(New | "Pending Approval" | Approved));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("One Point"; Rec."One Point")
                {
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    Applicationarea = all;
                }
                field(Description; Rec.Description)
                {
                    Applicationarea = all;
                }
                field("Appraisal Calender"; Rec."Appraisal Calender")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Leave Adjustments")
            {
            }
        }
    }

    trigger OnOpenPage()
    begin
        UserSetup.Get(UserId);
        UserSetup.TestField("Is HR Admin", true);
    end;

    var
        UserSetup: Record "User Setup";
}

