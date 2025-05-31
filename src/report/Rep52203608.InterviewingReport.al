report 52203608 "Interviewing Report"
{
    Caption = 'Interview Report';
    RDLCLayout = './ssrs/InterviewingReport.rdl';
    dataset
    {
        dataitem(InterviewingCommittee; "Interviewing Committee")
        {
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
                column(InterviewMemberStatus; Status)
                {
                }
            }
            dataitem("Requisition Questions";"Requisition Questions")
            {
                DataItemLinkReference = InterviewingCommittee;
                DataItemLink = "Requisition No" = field("Requisition No");
                column(Question; Question)
                {
                }
                column(Weight;Weight)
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
}
