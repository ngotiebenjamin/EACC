page 52203525 "Employee Change Request"
{
    CardPageID = "Change Request Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Change Request";
    SourceTableView = WHERE("Nature of Change" = FILTER(<> "Contract Renewal" | "New Contract" | "Asset Assignment" | "Contract Change Condition"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    Applicationarea = all;
                }
                field("Nature of Change"; Rec."Nature of Change")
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
                field("Effective Date";Rec."Effective Date")
                {
                    Applicationarea = all;
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        IanControlPageAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        IanControlPageAppearance
    end;

    trigger OnOpenPage()
    begin
        IanControlPageAppearance;
    end;

    var
        PageEditable: Boolean;

    local procedure IanControlPageAppearance()
    begin
        if Rec."Approval Status" in [Rec."Approval Status"::New] then
            PageEditable := true
        else
            PageEditable := false;
    end;
}

