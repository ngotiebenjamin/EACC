codeunit 52203508 "Recruitment Daily Queue"
{
    trigger OnRun()
    begin
        ClosePassedRequisition();
    end;

    procedure ClosePassedRequisition()
    var
        JobRequisition: Record "Job Requisition";
    begin
        JobRequisition.Reset();
        JobRequisition.SetFilter("Status",'%1|%2' ,JobRequisition."Status"::Approved, JobRequisition."Status"::Advertised);
        if JobRequisition.FindSet() then
            repeat
                if JobRequisition."End Date" < Today then begin
                    if JobApplicationsExist(JobRequisition."Requisition No") then
                    JobRequisition."Status" := JobRequisition."Status"::Closed
                    else
                        JobRequisition."Status" := JobRequisition."Status"::"Non Responsive";
                    JobRequisition.Closed := true;
                    JobRequisition.Modify(true);
                end;
            until JobRequisition.Next() = 0;
    end;

    local procedure JobApplicationsExist(requisitionNo: Code[20]): Boolean
    var
        JobApplication: Record "Job Applications";
        begin
            JobApplication.Reset();
            JobApplication.SetRange("Requisition No", requisitionNo);
            exit(JobApplication.FindFirst());
    end;

   
}
