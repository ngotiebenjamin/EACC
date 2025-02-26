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
                field("Overview Manager Name"; Rec."Overview Manager Name")
                {
                    Applicationarea = all;
                }
                field("Line Manager Mid Year Comments"; Rec."Line Manager Mid Year Comments")
                {
                    Applicationarea = all;
                }
                field("Overview Mid Year Comments"; Rec."Overview Mid Year Comments")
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
                field("Over View Manager Comments"; Rec."Over View Manager Comments")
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

