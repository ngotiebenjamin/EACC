page 52203713 "MY Approved List"
{
    CardPageID = "Appraisal Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Header";
    SourceTableView = WHERE("MY Appraisal Status" = CONST("Overview Manager"),
                            "New Employee" = CONST(false),
                            "Is Short Term" = CONST(false),
                            "Is Perfomance Improvement" = CONST(false));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal No"; Rec."Appraisal No")
                {
                    ApplicationArea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = all;
                }
                field("Level/Grade"; Rec."Level/Grade")
                {
                    ApplicationArea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    ApplicationArea = all;
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    ApplicationArea = all;
                }
                field("Appraisal Start Date"; Rec."Appraisal Start Date")
                {
                    ApplicationArea = all;
                }
                field("Appraisal End Date"; Rec."Appraisal End Date")
                {
                    ApplicationArea = all;
                }
                field("Mid Year Line Approval"; Rec."Mid Year Line Approval")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin

    end;

    var
        UserSetup: Record "User Setup";
}

