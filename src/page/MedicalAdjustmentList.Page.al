page 52203706 "Medical Adjustment List"
{
    Caption = 'Leave Adjustments List';
    CardPageID = "Medical Adjustment Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    RefreshOnActivate = true;
    SourceTable = "Medical Adjustment Header";
    SourceTableView = WHERE(Status = FILTER(New | "Pending Approval" | Approved));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Medical Adjustments No."; Rec."Medical Adjustments No.")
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
                field(Amount; Rec.Amount)
                {
                    Applicationarea = all;
                }
                field(Type; Rec.Type)
                {
                    Applicationarea = all;
                }
                field(Description; rec.Description)
                {
                    Applicationarea = all;
                }
                field("Job Group"; Rec."Job Group")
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

