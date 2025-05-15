page 52203965 "Application Qualifications"
{
    ApplicationArea = All;
    Caption = 'Application Qualifications';
    PageType = Listpart;
    SourceTable = "Job Application Qualification";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Application No."; Rec."Job Application No")
                {
                    ApplicationArea = All;
                }
                 field("Job Applicant No"; Rec."Job Applicant No")
                {
                    Applicationarea = all;
                }
                field(Sector; Rec.Sector)
                {
                    Applicationarea = all;
                }
                field(Level; Rec.Level)
                {
                    Caption = 'Level';
                }
                field("Academic Qualification"; Rec."Academic Qualification")
                {
                    Applicationarea = all;
                }
                field(Attainment; Rec.Attainment)
                {
                    Caption = 'Attainment';
                    Applicationarea = all;
                }
                field(Specialization;Rec.Specialization)
                {
                    Applicationarea = all;
                }
                field("From Date"; Rec."From Date")
                {
                    Applicationarea = all;
                }
                field("To Date"; Rec."To Date")
                {
                    Applicationarea = all;
                }
                field(Description; Rec.Description)
                {
                    Applicationarea = all;
                }
                field("Institution/Company"; Rec."Institution/Company")
                {
                    Applicationarea = all;
                }
                field(Comment; Rec.Comment)
                {
                    Applicationarea = all;
                }
                field("Attachement path"; Rec."Attachement path")
                {
                    Applicationarea = all;
                }
                field("Line No."; Rec."Line No.")
                {
                    Applicationarea = all;
                }
                field(Type; Rec.Type)
                {
                    Applicationarea = all;
                }
                field(Nature; Rec.Nature)
                {
                    Applicationarea = all;
                }
            }
        }
    }
}
