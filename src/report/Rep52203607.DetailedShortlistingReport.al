report 52203607 "Detailed Shortlisting Report"
{
    Caption = 'Detailed Shortlisting Report';
    RDLCLayout = './ssrs/Detailedshortlisting.rdl';
    dataset
    {
        dataitem(ShortListingCommittee; "ShortListing Committee")
        {
              column(CompanyPicture; CompanyInfo.Picture)
            {

            }
            column(Mission;CompanyInfo.Mission)
            {
            }
            column(Vision;CompanyInfo.Vision)
            {
            }
            column(CompanyAddress1; CompanyAddr[1])
            {
            }
            column(CompanyAddress2; CompanyAddr[2])
            {
            }
            column(CompanyAddress3; CompanyAddr[3])
            {
            }
            column(CompanyAddress4; CompanyAddr[4])
            {
            }
            column(CompanyAddress5; CompanyAddr[5])
            {
            }
            column(CompanyAddress6; CompanyAddr[6])
            {
            }
            column(CompanyAddress7; CompanyAddr[7])
            {
            }
            column(CompanyAddress8; CompanyAddr[8])
            {
            }
            column(JobCode; "Job Code")
            {
            }
            column(JobDescription; "Job Description")
            {
            }
            column(No; No)
            {
            }
            column(Treshold; Treshold)
            {
            }
            column(NoofMembers; "No. of Members")
            {
            }
            column(RequisitionNo; "Requisition No")
            {
            }
            column(RequisitionPurpose; "Requisition Purpose")
            {
            }
            column(StartDate; "Start Date")
            {
            }
            column(EndDate; "End Date")
            {
            }
              dataitem("R. Shortlisting Criteria";"R. Shortlisting Criteria")
            {
                DataItemLink= "Shortlist No." = field(No);
                DataItemLinkReference = ShortListingCommittee;
                RequestFilterFields = "Stage Code";
                column(ShortlistNo; "Shortlist No.")
                {
                }
                column(StageCode; "Stage Code")
                {
                }
                column(Criteria; "Stage Code" + '-'+ Qualification + '-('+"Qualification Description" + ')')
                {
                }
                column(Qualification_Description;"Qualification Description")
                {

                }
                column(Qualification; Qualification)
                {
                }
            dataitem("Shortlist Member Entries";"Shortlist Member Entries")
            {
                DataItemLink= "Shortlist No" = field("Shortlist No."),"Stage Code" = field("Stage Code");
                DataItemLinkReference = "R. Shortlisting Criteria";
                column(MemberName; "Member Name")
                {
                }
                column(Member_No;"Member No")
                {
                }
                column(ApplicationNo; "Application No")
                {
                }
                column(ProfileNo; "Profile No")
                {
                }
                column(Stage_Code;"Stage Code")
                {
                }
                column(Member_Name;"Member Name")
                {
                }
                column(Applicant_Name;"Applicant Name")
                {
                }
                column(PositionDescription; "Position Description")
                {
                }
                column(Status; Status)
                {
                }
                 column(SNo;SNo)
                {
                   
                }
                column(Shortlisting_Status;Status)
                {

                }
                 dataitem("Job Applications";"Job Applications")
                {
                    DataItemLink=  "No." = field("Application No");
                    DataItemLinkReference = "Shortlist Member Entries";
                    column(FullName;FullName)
                    {
                    }
                    column(Job_Application_status;"Job Application status")
                    {
                    }
                    column(Email; "E-Mail")
                    {
                    }
                    column(Phone; "Mobile Phone No.")
                    {
                    }
                    column(Gender;Gender)
                    {
                    }
                    column(County;County)
                    {
                    }
                }
                  trigger OnAfterGetRecord()
                begin
                    SNo += 1;
                end;
            }
            }
             dataitem("Shortlisting Members";"Shortlisting Members")
            {
                DataItemLink = "ShortList No" =field(No);
                DataItemLinkReference = ShortListingCommittee;
                column(Commitee_No;"Commitee No")
                {

                }
                column(Employee_Name;"Employee Name")
                {

                }
                column(Designation;Designation)
                {

                }
                column(Role;Role)
                {

                }
                column(Invite_Status;"Invite Status")
                {

                }
            }
            trigger OnAfterGetRecord()
            begin
                CalcFields("No. of Members");
            end;
            
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                
            }
        }
        
    }
      var
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyInfo: Record "Company Information";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
        StageCode: Code[10];
        SNo:Integer;
            trigger OnPreReport()
    begin
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;
}
