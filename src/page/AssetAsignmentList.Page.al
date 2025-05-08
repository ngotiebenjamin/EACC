page 52203458 "Asset Asignment List"
{
    CardPageID = "Asset Assignment";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Change Request";
    SourceTableView = WHERE("Nature of Change" = FILTER("Asset Assignment"));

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
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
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

