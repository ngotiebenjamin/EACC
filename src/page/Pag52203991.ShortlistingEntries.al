page 52203991 "Shortlisting Entries"
{
    ApplicationArea = All;
    Caption = 'Shortlisting Entries';
    PageType = ListPart;
    SourceTable = "Shortlist Member Entries";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Shortlist No"; Rec."Shortlist No")
                {
                    Editable =false;
                    ApplicationArea = all;
                }
                field("Stage Code";Rec."Stage Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Application No"; Rec."Application No")
                {
                    ApplicationArea = all;  
                    Editable= false;
                    trigger OnDrillDown()
                    var
                        JobApplication: Record "Job Applications";
                    begin
                        if JobApplication.Get(Rec."Application No") then begin
                            Page.Run(Page::"Job Application Card", JobApplication);
                        end else
                            Error('Job Application not found for the selected Member.');
                    end;

                }
                field("Profile No"; Rec."Profile No")
                {
                    Visible = false;
                }
                field("Member No"; Rec."Member No")
                {
                   ApplicationArea = all;
                    Editable = false;
                }
                field("Member Name"; Rec."Member Name")
                {
                    Visible = true;
                }
                field("Applicant Name"; Rec."Applicant Name")
                {
                    Editable = false;
                    ApplicationArea = all;
                    trigger OnDrillDown()
                    var
                    ApplicantProfile: Record "Job Applicant Profiles";
                    begin
                        if ApplicantProfile.Get(Rec."Profile No") then begin
                            Page.Run(Page::"Job Applicant Profile Card", ApplicantProfile);
                        end else
                            Error('Job Applicant Profile not found for the selected Member.');
                    end;
                }
                field("Position Description"; Rec."Position Description")
                {
                    Visible = false;
                     ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    //Editable = false;
                     ApplicationArea = all;
                }
                field(Preference; Rec.Preference)
                {
                    Applicationarea = all;
                }
                field("Rejection Comments"; Rec."Rejection Comments")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    procedure FilterByMember(MemberNo: Code[20])
    var
        ShortlistMemberEntries: Record "Shortlist Member Entries";
    begin
        ShortlistMemberEntries := Rec;
       CurrPage.GetRecord(ShortlistMemberEntries);
       ShortlistMemberEntries.SetRange("Member No", MemberNo);
       CurrPage.SetSelectionFilter(ShortlistMemberEntries);
       CurrPage.Update();

    end;
   
}
