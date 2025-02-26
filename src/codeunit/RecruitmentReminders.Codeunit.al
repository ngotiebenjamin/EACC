codeunit 52203481 "Recruitment Reminders"
{

    trigger OnRun()
    begin
        IanCloseJobAdvert;
    end;

    local procedure IanCloseJobAdvert()
    var
        HumanResourcesSetup: Record "Human Resources Setup";
        IansoftFactory: Codeunit IanSoftFactory;
        JobRequisition: Record "Job Requisition";
        UserSetup: Record "User Setup";
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        Body: Text;
        Subject: Text;
        Employee: Record Employee;
    begin
        HumanResourcesSetup.Get;
        JobRequisition.Reset();
        JobRequisition.SetRange(Status, JobRequisition.Status::Advertised);
        if JobRequisition.FindFirst() then begin
            repeat
                if CalcDate(HumanResourcesSetup."Job Advert Period", JobRequisition."Date Advertised") = Today then begin
                    JobRequisition.Closed := true;
                    if JobRequisition.Modify then begin
                        UserSetup.Reset();
                        UserSetup.SetRange("Job Req Notification", true);
                        if UserSetup.FindSet then begin
                            repeat
                                Employee.Reset();
                                Employee.Get(UserSetup."Employee No.");
                                Recipient.Add(Employee."Company E-Mail");
                                Subject := 'Job Advert Expiry';
                                Body := 'Dear ' + Format(Employee."Full Name") +
                                      '<br><br> This is to notify you that the job advert for psotion ' + Format(JobRequisition."Job Description") +
                                      ' has expired<br><br>' +
                                      'This is a system generated e-mail, do not reply to it' +
                                      'Regards<br>HR';
                                IansoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
                            until UserSetup.Next = 0;
                        end;
                    end;
                end;
            until JobRequisition.Next = 0;
        end;
    end;
}

