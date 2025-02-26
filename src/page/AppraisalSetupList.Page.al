page 52203443 "Appraisal Setup List"
{
    CardPageID = "Appraisal Ratings";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal Code"; Rec."Appraisal Code")
                {
                    Applicationarea = all;
                }
                field("Appraisal Description"; Rec."Appraisal Description")
                {
                    Applicationarea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Running Period"; Rec."Running Period")
                {
                    Applicationarea = all;
                }
                field("KRAs Weight"; Rec."KRAs Weight")
                {
                    Applicationarea = all;
                }
                field("Max KRA Weight"; Rec."Max KRA Weight")
                {
                    Applicationarea = all;
                }
                field("Total Appraisals"; Rec."Total Appraisals")
                {
                    Applicationarea = all;
                }
                field("Approved Appraisals"; Rec."Approved Appraisals")
                {
                    Applicationarea = all;
                }
                field("Job Group"; Rec."Department Code")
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

