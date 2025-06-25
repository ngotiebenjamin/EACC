page 52203653 "Job Applicant Profile Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Job Applicant Profiles";

    layout
    {
        area(content)
        {
            group(General)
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
                field(Initials; rec.Initials)
                {
                    Applicationarea = all;
                }
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                }
                field(Gender; rec.Gender)
                {
                    Applicationarea = all;
                }
                field(Religion;Rec.Religion)
                {
                    Applicationarea = all;
                }
                field(Ethnicity;Rec.Ethnicity)
                {
                    Applicationarea = all;
                }
            }
            field("Sample Text";"Sample Text")
            {
                Applicationarea = all;
                Multiline = true;
            }
            group(Communication)
            {
                field(Address; rec.Address)
                {
                    Applicationarea = all;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    Applicationarea = all;
                }
                field(City; rec.City)
                {
                    Applicationarea = all;
                }
                field("Post Code"; Rec."Post Code")
                {
                    Applicationarea = all;
                }
                field(County; rec.County)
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
                field(Verified; rec.Verified)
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
                field(Picture; rec.Image)
                {
                    Applicationarea = all;
                }
                field("Birth Date"; Rec."Birth Date")
                {
                    Applicationarea = all;
                }
                field("Describe Disability"; Rec."Describe Disability")
                {
                    Applicationarea = all;
                }
                field(Disabled; rec.Disabled)
                {
                    Applicationarea = all;
                }
                field(Age; rec.Age)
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
                field(EmployeeNo; rec.EmployeeNo)
                {
                    Applicationarea = all;
                }
                field("KRA Number"; Rec."KRA Number")
                {
                    Applicationarea = all;
                }
                field(PortalId; rec.PortalId)
                {
                    Applicationarea = all;
                }
                field("Accepted Data Protec Terms"; Rec."Accepted Data Protec Terms")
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
            part(Control27;"Job Applicant Referees")
            {
                Caption = 'Referees';
                ApplicationArea = All;
                SubPageLink = "Job Applicant No" = FIELD("No.");
            }
            part(Control30; "Job Applicant Work Exp.")
            {
                Caption = 'Work Experience';
                ApplicationArea = All;
                SubPageLink = "Applicant No" = FIELD("No.");
            }
            part(Control33; "Job Applicant Qualifications")
            {
                Caption = 'Qualifications';
                ApplicationArea = All;
                SubPageLink = "Job Applicant No" = FIELD("No.");
            }
            part(Control35; "Applicant Prof Qualifications")
            {
                Caption = 'Professional Qualifications';
                ApplicationArea = All;
                SubPageLink = "Job Applicant No" = FIELD("No.");
            }
            part(Control36; "Applicant Memberships")
            {
                Caption = 'Memberships';
                ApplicationArea = All;
                SubPageLink = "Applicant No." = FIELD("No.");
            }
            part(Control38; "Applicant Documents")
            {
                Caption = 'Documents';
                ApplicationArea = All;
                SubPageLink = "Applicant No." = FIELD("No.");
            }
            part(Control37; "Job Applicant Relatives")
            {
                Caption = 'Next of Kin';
                Visible = false;
                ApplicationArea = All;
                SubPageLink = "Applicant No" = FIELD("No.");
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
                    ApplicantProfile.SetRange("No.", Rec."No.");
                    if ApplicantProfile.FindFirst() then begin
                        Report.Run(Report::"Applicant Profile", true, true, ApplicantProfile);
                    end else
                        Error('Applicant Profile not found for %1', Rec."No.");
                end;

            }
            action(Parse)
            {
                 ApplicationArea = All;
                Caption = 'Parse';
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                JobApplicationManagement: Codeunit "Job Application Management";
                begin
                    JobApplicationManagement.GetParsedData(Rec."No.","Sample Text");
                end;
            }
           
        }
    }
    var
    "Sample Text":Text;
}

