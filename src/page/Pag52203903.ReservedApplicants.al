page 52203903 "Reserved Applicants"
{
    ApplicationArea = All;
    Caption = 'Reserved Applicants';
    CardPageID = "Job Application Card";
    PageType = list;
    UsageCategory = Lists;
    SourceTable = "Job Applications";
    SourceTableView = WHERE("Job Application status" = CONST("Regret Letter"));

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
                field("First Name"; Rec."First Name")
                {
                    Applicationarea = all;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    Applicationarea = all;
                }
                field("Last Name"; Rec."Last Name")
                {
                    Applicationarea = all;
                }
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                }
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field(Qualifications; Rec.QualificationDetails)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            
          
        }
    }

    trigger OnOpenPage()
    begin
    Rec.FilterGroup(2);
    Rec.SetFilter(Preference,'<>%1','');
    InterviewPreference.Reset();
    InterviewPreference.SetRange("Send Polite Regret",true);
    if InterviewPreference.FindFirst() then
    Rec.SetRange(Preference,InterviewPreference."Shortlist Preference");
    Rec.FilterGroup(0);
    
    end;
    trigger OnAfterGetRecord()
    begin
     
    end;

    var
        JobAplicationManagement: Codeunit "Job Application Management";
        JobApplications: Record "Job Applications";
        InterviewPreference: Record "Interview Preference";
        gg: Page "Requests to Approve";
}

