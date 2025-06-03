page 52203971 "Job Applicant Membership"
{
    ApplicationArea = All;
    Caption = 'Job Applicant Membership';
    PageType = Listpart;
    SourceTable = "Job Applicant Membership";
    
    
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Application No.";Rec."Application No.")
                {
                    ApplicationArea = All;
                }
                field("Applicant No."; Rec."Applicant No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Membership Body"; Rec."Membership Body")
                {
                    ApplicationArea = All;
                }
                field("Membership Category";Rec."Membership Category")
                {
                    ApplicationArea = All;
                }
                field("Membership No";Rec."Membership No")
                {
                    ApplicationArea = All;
                }
                field("Renewal Frequency";Rec."Renewal Frequency")
                {
                    ApplicationArea = All;
                }
                field("Renewal Cost";Rec."Renewal Cost")
                {
                    ApplicationArea = All;
                }
                field("Other Membership";Rec."Other Membership")
                {
                    ApplicationArea=All;
                }
                  field("Document Link";Rec."Document Link")
                {
                    ApplicationArea = All;
                  
                }
                field("Line No.";Rec."Line No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}


