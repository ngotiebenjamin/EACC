codeunit 52203450 "Generate Due Clearance Form"
{

    trigger OnRun()
    var
        Employee: Record Employee;
    begin
        EmployeeExit.Reset();
        EmployeeExit.SetRange(Status, EmployeeExit.Status::Approved);
        if EmployeeExit.FindSet then begin
            repeat
                HrNotificationSetup.Get;
                if CalcDate(HrNotificationSetup.Clearance, Today) = EmployeeExit."Date of Exit" then begin
                    ExitClearanceForm.Reset();
                    ExitClearanceForm.SetRange("Exit No", EmployeeExit."Exit No");
                    if not ExitClearanceForm.FindFirst() then
                        if EmployeeExitManagement.IanGenerateClearanceForm(EmployeeExit) <> '' then begin
                            Employee.Get(EmployeeExit."Employee No");
                            Employee.Get(EmployeeExit."Employee No");
                            Recepient.Add(Employee."Company E-Mail");
                            Subject := 'Clearance Form';
                            Body := 'Dear ' + Format(Employee."First Name") +
                                  '<br>Your exit clearance form has been generated ' +
                                  '<br>Kindly log in to the hrmis self service portal and start your clearance' +
                                  '<br><br>This is a system generated email, kindly do not reply to it<br>Regards';
                            IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                        end;
                end;
            until EmployeeExit.Next = 0;
        end;
    end;

    var
        EmployeeExit: Record "Employee Exit";
        EmployeeExitManagement: Codeunit "Employee Exit Management";
        ExitClearanceForm: Record "Exit Clearance Form";
        HasClearanceForm: Boolean;
        SenderAddress: Text;
        SenderName: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        Employee: Record Employee;
        HrNotificationSetup: Record "Hr Notification Setup";
}

