report 52203610 "Detailed Interview Matrix"
{
    Caption = 'Detailed Interview Matrix';
     RDLCLayout = './ssrs/DetailedInterviewMatrix.rdl';
    dataset
    {
        dataitem(InterviewingCommittee; "Interviewing Committee")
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
            column(No; No)
            {
            }
            column(JobCode; "Job Code")
            {
            }
            column(JobDescription; "Job Description")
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
            column(Status; Status)
            {
            }
            column(StartDate; "Start Date")
            {
            }
            column(EndDate; "End Date")
            {
            }
            column(ApprovalStatus; "Approval Status")
            {
            }
            dataitem("Interviewing Members"; "Interviewing Members")
            {
                DataItemLinkReference = InterviewingCommittee;
                DataItemLink = "Interview No" = field(No);
                column(Interview_No; "Interview No")
                {
                }
                column(Commitee_No; "Commitee No")
                {
                }
                column(Employee_Name; "Employee Name")
                {
                }
                column(Role; Role)
                {
                }
                column(Designation; Designation)
                {

                }
                column(InterviewMemberStatus; Status)
                {
                }
            }
            dataitem("Requisition Questions"; "Requisition Questions")
            {
                DataItemLinkReference = InterviewingCommittee;
                DataItemLink = "Requisition No" = field("Requisition No");
                column(Category; Category)
                {
                }
                column(Question; Question)
                {
                }
                column(Weight; Weight)
                {
                }
                column(QSNo; QSNo)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    QSNo += 1;
                end;
            }
            dataitem("Interview Member Entries";"Interview Member Entries")
            {
                DataItemLinkReference = InterviewingCommittee;
                DataItemLink = "Interview No" = field(No);
                column(Application_No; "Application No")
                {
                }
                column(EntrQuestion;Question)
                {
                }
                column(Member_No;"Member No")
                {
                }
                column(Member_Name; "Member Name")
                {
                }
                column(Profile_No;"Profile No")
                {
                }
                column(Applicant_Name; "Applicant Name")
                {
                }
                column(Score;Score)
                {
                }
                column(Maximum_Score;"Maximum Score")
                {}
                trigger OnAfterGetRecord()
                begin
                end;
            }
           
            trigger OnAfterGetRecord()
            begin
                QSNo := 0;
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
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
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
