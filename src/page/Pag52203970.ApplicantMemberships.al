page 52203970 "Applicant Memberships"
{
    ApplicationArea = All;
    Caption = 'Applicant Memberships';
    PageType = ListPart;
    SourceTable = "Applicant Membership";
  
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Applicant No."; Rec."Applicant No.")
                {
                    ApplicationArea = All;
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
                    Editable = false;
                    trigger OnDrillDown()
                    begin
                        Hyperlink(Rec."Document Link");
                    end;
                  
                }
                field(Attached;Rec.Attached)
                {
                    ApplicationArea = All;
                   
                }
            }
        }
    }
    actions{
        area(Processing)
        {
            action(Upload)
            {
                ApplicationArea = All;
                Caption = 'Upload';
                Image = Import;
                ToolTip = 'Upload Referee Details';
                trigger OnAction()
                var
                    SharepointIntegration: Codeunit "SharePoint Integration";
                begin
                   Rec."Document Link":= SharepointIntegration.UploadApplicantFile(Rec."Applicant No.");
                   Rec.Modify();
                end;
            }
        }
    }
}
