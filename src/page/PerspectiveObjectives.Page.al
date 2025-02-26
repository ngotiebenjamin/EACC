page 52203783 "Perspective Objectives"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Objectives";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("KPI Description"; Rec."KPI Description")
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    Applicationarea = all;
                }
                field("Created On"; Rec."Created On")
                {
                    Applicationarea = all;
                }
                field("Objective Details"; Rec."Objective Details")
                {
                    Applicationarea = all;
                }
                field("Appraisal Calender"; Rec."Appraisal Calender")
                {
                    Applicationarea = all;
                }
                field("Appraisal Period"; Rec."Appraisal Period")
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

