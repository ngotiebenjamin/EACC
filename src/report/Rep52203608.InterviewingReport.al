report 52203608 "Interviewing Report"
{
    Caption = 'Interview Report';
    RDLCLayout = './ssrs/InterviewingReport.rdl';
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
                column(Interview_No;"Interview No")
                {
                }
                column(Commitee_No;"Commitee No")
                {
                }
                column(Employee_Name;"Employee Name")
                {
                }
                column(Role;Role)
                {
                }
                column(Designation; Designation)
                {

                }
                column(InterviewMemberStatus; Status)
                {
                }
            }
            dataitem("Requisition Questions";"Requisition Questions")
            {
                DataItemLinkReference = InterviewingCommittee;
                DataItemLink = "Requisition No" = field("Requisition No");
                column(Category; Category)
                {
                }
                column(Question; Question)
                {
                }
                column(Weight;Weight)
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
            dataitem("Job Interview"; "Job Interview")
            {
                DataItemLink = "Requisition No" = field("Requisition No");
                DataItemLinkReference = InterviewingCommittee;
                dataitem("Applicants To Invite For Int."; "Applicants To Invite For Int.")
                {
                    DataItemLinkReference = "Job Interview";
                    DataItemLink = "Interview No" = field("Interview No");
                    column(Applicant_Name;"Applicant Name")
                    {
                    }
                    column(Email_Address;"Email Address")
                    {
                    }
                    column(Phone_No;"Phone No")
                    {
                    }
                    column(ID_Number;"ID Number")
                    {
                    }
                    column(Interview_Score;"Interview Score")
                    {
                    }
                    column(Recommended;Format(Recommended))
                    {
                    }

                }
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

    trigger OnPreReport()
    begin
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;
}
