report 52203611 "Due Diligence Report"
{
    Caption = 'Due Diligence Report';
    RDLCLayout = './ssrs/DueDiligence.rdl';
    dataset
    {
        dataitem(RequisitionDueDiligence; "Requisition Due Diligence")
        {
              column(CompanyPicture; CompanyInfo.Picture)
            {

            }
            column(Mission; CompanyInfo.Mission)
            {
            }
            column(Vision; CompanyInfo.Vision)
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
            column(RequisitionNo; "Requisition No.")
            {
            }
            column(JobCode; "Job Code")
            {
            }
            column(JobDescription; "Job Description")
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
            dataitem("Due Diligence Lines";"Due Diligence Lines")
            {
                DataItemLink = "Requisition No." = field("Requisition No.");
                column(Applicant_No_;"Applicant No.")
                {
                }
                column(Applicant_Name;"Applicant Name")
                {
                }
                column(Email;"Email Address")
                {
                }
                column(Phone_No;"Phone No")
                {
                }
                column(ID_Number;"ID Number")
                {
                }
                column(Status;Status)
                {
                }
            }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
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
        SNo: Integer;
        QSNo: Integer;
        AverageScore: Decimal;
        InterviewMemberEntries: Record "Interview Member Entries";

    trigger OnPreReport()
    begin
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;
}
