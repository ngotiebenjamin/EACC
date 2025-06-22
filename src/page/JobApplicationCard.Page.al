page 52203658 "Job Application Card"
{
    DeleteAllowed = false;
    Editable = true;
   // InsertAllowed = false;
    ModifyAllowed = true;
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Job Applications";

    layout
    {
        area(content)
        {
            group(General)
            {
               // Editable = false;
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
                field(Initials; Rec.Initials)
                {
                    Applicationarea = all;
                }
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                }
                field(Gender; Rec.Gender)
                {
                    Applicationarea = all;
                }
                field("Cover Letter"; Rec."Cover Letter")
                {
                    Applicationarea = all;
                }
                field("Curriculum Vitae"; Rec."Curriculum Vitae")
                {
                    Applicationarea = all;
                }
                field("Job Application status"; Rec."Job Application status")
                {
                    Applicationarea = all;
                }
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
                field("Reference No";Rec."Reference No")
                {
                    Applicationarea = all;
                }
                field("Profile No"; Rec."Profile No")
                {
                    Applicationarea = all;
                    trigger OnValidate()
                    begin
                      //  CurrPage.Update();
                    end;
                }
                field("Application Feedback"; Rec."Application Feedback")
                {
                    MultiLine = true;
                    RowSpan = 5;
                }
                field(Score; Rec.Score)
                {
                    Applicationarea = all;
                }
                field("Shortlist Entries"; Rec."Shortlist Entries")
                {
                    Applicationarea = all;
                }
                field("Unsuccessful Reason";Rec."Unsuccessful Reason")
                {
                    ApplicationArea = All;
                }
            }
            group(Choice)
            {
                field(Preference; Rec.Preference)
                {
                    Applicationarea = all;
                }
                field("Referee Response"; Rec."Referee Response")
                {
                    Applicationarea = all;
                }
                field("Accept Offer Letter";Rec."Accept Offer Letter")
                {
                    Applicationarea = all;
                }
            }
            group(Communication)
            {
                field(Address; Rec.Address)
                {
                    Applicationarea = all;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    Applicationarea = all;
                }
                field(City; Rec.City)
                {
                    Applicationarea = all;
                }
                field("Post Code"; Rec."Post Code")
                {
                    Applicationarea = all;
                }
                field(County; Rec.County)
                {
                    Applicationarea = all;
                }
                field("Sub County";Rec."Sub County")
                {
                    Applicationarea = all;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    Applicationarea = all;
                }
                field("Mobile Phone No."; Rec."Mobile Phone No.")
                {
                    Applicationarea = all;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    Applicationarea = all;
                }
            }
            group("Other Information")
            {
                field(Picture; Rec.Image)
                {
                    Applicationarea = all;
                }
                field("Birth Date"; Rec."Birth Date")
                {
                    Applicationarea = all;
                }
                field(Disabled; Rec.Disabled)
                {
                    Applicationarea = all;
                }
                field("Describe Disability"; Rec."Describe Disability")
                {
                    Applicationarea = all;
                }
                
                field(Age; Rec.Age)
                {
                    Applicationarea = all;
                }
                field("National ID"; Rec."National ID")
                {
                    Applicationarea = all;
                }
                field("SHIF Number"; Rec."SHIF Number")
                {
                    Applicationarea = all;
                }
                field("NSSF Number"; Rec."NSSF Number")
                {
                    Applicationarea = all;
                }
                field("KRA Number"; Rec."KRA Number")
                {
                    Applicationarea = all;
                }
                field("Marital Status"; Rec."Marital Status")
                {
                    Applicationarea = all;
                }
                field("Applicant Type";Rec."Applicant Type")
                {
                    Applicationarea = all;
                }
            }
             part(Control33; "Application Qualifications")
            {
                 Caption = 'Qualifications';
               ApplicationArea = All;
                SubPageLink ="Job Application No" =field("No."), "Job Applicant No" = FIELD("Profile No");
            }
            part(Control30; "Job Application Work Exp.")
            {
                 Caption = 'Work Experience';
              ApplicationArea = All;
                 SubPageLink = "Job Application No" = FIELD("No."), "Job Applicant No" = FIELD("Profile No");
            }
            part(Control35; "Application Prof Qualification")
            {
                 Caption = 'Professional Qualifications';
                 SubPageLink = "Job Application No" = field("No."), "Job Applicant No" = FIELD("Profile No");
            }
            part(Control31; "Job Applicant Membership")
            {
                Caption = 'Membership';
                SubPageLink = "Application No." = FIELD("No.");
            }
            part(Control27; "Job Application Referees")
            {
                Caption = 'Referees';
                SubPageLink = "Application No" = FIELD("No."), "Job Applicant No" = FIELD("Profile No");
            }
           
            part(Control32; "Job Applicant Hobbies")
            {
                Visible = false;
             ApplicationArea = All;
                SubPageLink = "Job Application No" = FIELD("No.");
            }
              part(Control38; "Applicant Documents")
            {
                Caption = 'Documents';
                ApplicationArea = All;
                SubPageLink = "Applicant No." = FIELD("Profile No");
            }
           
            part(Control34;"Application Sychometric Quiz")
            {
                Caption = 'Sychometric Questions';
                SubPageLink = "Job Application No." = FIELD("No.");
                ApplicationArea = All;

            }
        }
    }

    actions
    {
        area(Processing)
        {  
             action("Applicant Profile")
            {
                ApplicationArea = All;
                Caption = 'Applicant Profile';
                Promoted = true;
                PromotedCategory = Report;
                trigger OnAction()
                var
                ApplicantProfile: Record "Job Applicant Profiles";
                begin
                    ApplicantProfile.Reset();
                    ApplicantProfile.SetRange("No.", Rec."Profile No");
                    if ApplicantProfile.FindFirst() then begin
                        Report.Run(Report::"Applicant Profile", true, true, ApplicantProfile);
                    end else
                        Error('Applicant Profile not found for %1', Rec."Profile No");
                end;

            }
        }
    }
}

