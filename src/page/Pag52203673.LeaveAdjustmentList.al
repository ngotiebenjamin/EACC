page 52203673 "Leave Adjustment List"
{
    Caption = 'Leave Adjustments List';
    CardPageID = "Leave Adjustment Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    RefreshOnActivate = true;
    SourceTable = "Leave Adjustment Header";
    SourceTableView = WHERE(Status = FILTER(New | "Pending Approval" | Approved));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Leave Adjustments No."; Rec."Leave Adjustments No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = all;
                }
                field("No. Of Days"; Rec."No. Of Days")
                {
                    ApplicationArea = all;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = all;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = all;
                }
                field("Job Group"; Rec."Job Group")
                {
                    ApplicationArea = all;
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

