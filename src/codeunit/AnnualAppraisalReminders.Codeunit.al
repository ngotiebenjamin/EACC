codeunit 52203426 "Annual Appraisal Reminders"
{

    trigger OnRun()
    var
        Employee: Record Employee;
    begin
        /*AppraisalHeader.Reset();
        AppraisalHeader.SETRANGE("Is Long Term",TRUE);
        AppraisalHeader.SETRANGE("MY Start Date",TODAY);
        IF AppraisalHeader.FINDSET THEN
          BEGIN
            REPEAT
              IanSendMidYearReviewReminder(AppraisalHeader."Employee No",AppraisalHeader."MY Start Date",AppraisalHeader."MY End Date");
            UNTIL AppraisalHeader.NEXT=0;
          END;*/

        Employee.Reset();
        Employee.SetRange("Type of Employee", Employee."Type of Employee"::Contract);
        Employee.SetRange(Status, Employee.Status::Active);
        if Employee.FindSet then begin
            repeat
                IanSendEndYearReviewReminder(Employee."No.", AppraisalHeader."EY Start Date", AppraisalHeader."EY End Date");
            until Employee.Next = 0;
        end;

    end;

    var
        AppraisalHeader: Record "Appraisal Header";

    local procedure IanSendMidYearReviewReminder(EmpNo: Code[20]; StartDate: Date; EndDate: Date)
    var
        Employee: Record Employee;
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if Employee.Get(EmpNo) then begin
            Recepient.Add(Employee."Company E-Mail");
            Subject := 'Mid Year Appraisal Review';
            Body := 'Dear ' + Format(Employee."First Name") +
                  '<br><br> This is to remid you that Mid year review starts on ' + Format(StartDate) +
                  'and ends on ' + Format(EndDate) + ' <br>If you have done your review kindly ignore ' +
                  '<br><br> Regards<br>Human Resources Department';
            IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
        end;
    end;

    local procedure IanSendEndYearReviewReminder(EmpNo: Code[20]; StartDate: Date; EndDate: Date)
    var
        Employee: Record Employee;
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Body: Text;
        Subject: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if Employee.Get(EmpNo) then begin
            Recepient.Add(Employee."Company E-Mail");
            Subject := 'PMS END YEAR REVIEW FOR THE YEAR 2022/2023';
            Body := 'Dear ' + Format(Employee."First Name") +
                  '<br><br> This is to remind you that the 2022/23 PMS End-Year review evaluations will commence on 1st July 2023 to end on 31st August 2023.' +
                  '<br><br>Kindly familiarize yourself with the Stepwise End-Year review process guides which are now available on the ESS under ESS Manuals.' +
                  '<br><br>You can confirm your PMS review status on the ESS dashboard under- Current Performance Appraisal status' +
                  '<br><br>Regards,' +
                  '<br><br>HR Department';
            IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
        end;
    end;
}

