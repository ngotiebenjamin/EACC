page 52203454 "Archived Appraisals"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Appraisal Header";
    SourceTableView = WHERE("EY Appraisal Status" = CONST(Closed),
                            "Is Long Term" = CONST(true));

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
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field("Supervisor Name"; Rec."Supervisor Name")
                {
                    Applicationarea = all;
                }
                field("Supervisor[2] Name"; Rec."Supervisor[2] Name")
                {
                    Applicationarea = all;
                }
                field("Supervisor One Mid Year Comments"; Rec."SupervisorOne MidYear Comments")
                {
                    Applicationarea = all;
                }
                field("Supersor Two Mid Year Comments"; Rec."Supersor Two Mid Year Comments")
                {
                    Applicationarea = all;
                }
                field("Mid Year Overrall rating"; Rec."Mid Year Overrall rating")
                {
                    Applicationarea = all;
                }
                field("Supervisor Overall Comments"; Rec."Supervisor Overall Comments")
                {
                    Applicationarea = all;
                }
                field("Supervisor Two Comments"; Rec."Supervisor Two Comments")
                {
                    Applicationarea = all;
                }
                field("Overall Score"; Rec."Overall Score")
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

