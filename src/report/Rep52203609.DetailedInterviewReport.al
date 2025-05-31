report 52203609 "Detailed Interview Report"
{
    Caption = 'Detailed Interview Report';
    RDLCLayout = './ssrs/DetailedInterview.rdl';
    dataset
    {
        dataitem(InterviewingCommittee; "Interviewing Committee")
        {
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
}
