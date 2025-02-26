page 52203575 "EY Supervisor List"
{
    CardPageID = "Appraisal Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    Applicationarea = all;
    SourceTable = "Appraisal Header";
    SourceTableView = WHERE("EY Appraisal Status" = CONST("Supervisor Level"),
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
                field("Level/Grade"; Rec."Level/Grade")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    Applicationarea = all;
                }
                field("Appraisal Start Date"; Rec."Appraisal Start Date")
                {
                    Applicationarea = all;
                }
                field("Appraisal End Date"; Rec."Appraisal End Date")
                {
                    Applicationarea = all;
                }
                field("Supervisor No"; Rec."Supervisor No")
                {
                    Applicationarea = all;
                }
                field("End Year Submition"; Rec."End Year Submition")
                {
                    Applicationarea = all;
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


page 52203900 "EY Supervisor List-P"
{
    CardPageID = "Appraisal Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    Applicationarea = all;
    SourceTable = "Appraisal Header";
    SourceTableView = WHERE("EY Appraisal Status" = CONST("Supervisor Level"),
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
                field("Level/Grade"; Rec."Level/Grade")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    Applicationarea = all;
                }
                field("Appraisal Start Date"; Rec."Appraisal Start Date")
                {
                    Applicationarea = all;
                }
                field("Appraisal End Date"; Rec."Appraisal End Date")
                {
                    Applicationarea = all;
                }
                field("Supervisor No"; Rec."Supervisor No")
                {
                    Applicationarea = all;
                }
                field("End Year Submition"; Rec."End Year Submition")
                {
                    Applicationarea = all;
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

