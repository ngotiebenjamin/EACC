report 52203596 "Interview Report"
{
    ApplicationArea = All;
    Caption = 'Interview Report';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './ssrs/InterviewReport.rdl';
    dataset
    {
        dataitem(JobInterview; "Job Interview")
        {
            column(InterviewNo; "Interview No")
            {
            }
            column(InterviewDate; "Interview Date")
            {
            }
            column(InterviewVenueType; "Interview Venue Type")
            {
            }
            column(InterviewVenue; "Interview Venue")
            {
            }
            column(InvitationSent; "Invitation Sent")
            {
            }
            column(JobPurpose; "Job Purpose")
            {
            }
            column(Jobdescription; "Job description")
            {
            }
            column(RequisitionNo; "Requisition No")
            {
            }
            column(Source; Source)
            {
            }
            dataitem("Job Requisition";"Job Requisition")
            {
                DataItemLink = "Requisition No" = field("Requisition No");
                column(Job_Description;"Job Description")
                {
                    
                }
                 column(Grade;Grade)
                {
                    
                }
                 column(Pointer;Pointer)
                {
                    
                }
            }
            dataitem("Applicants To Invite For Int.";"Applicants To Invite For Int.")
            {
                DataItemLink = "Interview No" = field("Interview No");
                column(Job_Application_No;"Job Application No")
                {

                }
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
                 column(From_Time;"From Time")
                {
                    
                }
                 column(To_Time;"To Time")
                {
                    
                }
            }
            dataitem("Interviewing Members";"Interviewing Members")
            {
                DataItemLink = "Interview No" =field("Interview No");
                DataItemTableView = where("Commitee No"=filter(<>''));
                 column(Commitee_No;"Commitee No")
                {
                    
                }
                 column(Employee_Name;"Employee Name")
                {
                    
                }
                 column(InterviewMemeberStatus;Status)
                {
                    
                }
            }
            dataitem("Requisition Questions";"Requisition Questions")
            {
                DataItemLink = "Requisition No" = field("Requisition No");
                 column(Question;Question)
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
        actions
        {
            area(Processing)
            {
            }
        }
    }
}
