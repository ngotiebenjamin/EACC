codeunit 52203446 "Disciplinary management"
{

    trigger OnRun()
    begin
    end;

    var
        IanSoftFactory: Codeunit IanSoftFactory;

    [IntegrationEvent(false, false)]
    procedure IanOnReportDisciplinaryCase(DisciplinaryCaseHeader: Record "Disciplinary Case Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnBeforeReportDisciplinaryCase(DisciplinaryCaseHeader: Record "Disciplinary Case Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnAfterReportDisciplinaryCase(DisciplinaryCaseHeader: Record "Disciplinary Case Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnArchiveDisciplinaryCase(DisciplinaryCaseHeader: Record "Disciplinary Case Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnBeforeArchiveDisciplinaryCase(DisciplinaryCaseHeader: Record "Disciplinary Case Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnAfterArchiveDisciplinaryCase(DisciplinaryCaseHeader: Record "Disciplinary Case Header")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Disciplinary management", 'IanOnReportDisciplinaryCase', '', false, false)]
    local procedure IanReportCase(DisciplinaryCaseHeader: Record "Disciplinary Case Header")
    var
        DisciplinaryCaseLines: Record "Disciplinary Case Lines";
    begin

        IanOnBeforeReportDisciplinaryCase(DisciplinaryCaseHeader);
        DisciplinaryCaseHeader.Validate(Status, DisciplinaryCaseHeader.Status::Reported);
        if DisciplinaryCaseHeader.Modify(true) then
            Message('Case No. %1 has been successfully reported', DisciplinaryCaseHeader.No);

        IanOnAfterReportDisciplinaryCase(DisciplinaryCaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Disciplinary management", 'IanOnArchiveDisciplinaryCase', '', false, false)]
    local procedure IanArchiveCase(DisciplinaryCaseHeader: Record "Disciplinary Case Header")
    begin

        IanOnBeforeArchiveDisciplinaryCase(DisciplinaryCaseHeader);
        DisciplinaryCaseHeader.Validate(Status, DisciplinaryCaseHeader.Status::Resolved);
        if DisciplinaryCaseHeader.Modify(true) then
            Message('Case No. %1 has been successfully Archived', DisciplinaryCaseHeader.No);

        IanOnAfterArchiveDisciplinaryCase(DisciplinaryCaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Disciplinary management", 'IanOnAfterReportDisciplinaryCase', '', false, false)]
    local procedure IanNotifyReportedEmployee(DisciplinaryCaseHeader: Record "Disciplinary Case Header")
    var
        Employee: Record Employee;
        DisciplinaryCaseLines: Record "Disciplinary Case Lines";
        SenderName: Text;
        SenderAddress: Text;
        Body: Text;
        Subject: Text;
        Recepient: list of [Text];
    begin
        DisciplinaryCaseLines.Reset();
        DisciplinaryCaseLines.SetRange("Disciplinary No", DisciplinaryCaseHeader.No);
        if DisciplinaryCaseLines.FindSet then begin
            if Employee.Get(DisciplinaryCaseLines."Employee No") then begin
                Recepient.Add(Employee."E-Mail");
                Subject := 'DISCIPLINARY';
                Body := 'Test Mail';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Disciplinary management", 'IanOnAfterArchiveDisciplinaryCase', '', false, false)]
    local procedure IanNotifyInvolvedEmployee(DisciplinaryCaseHeader: Record "Disciplinary Case Header")
    var
        Employee: Record Employee;
        DisciplinaryCaseLines: Record "Disciplinary Case Lines";
        SenderName: Text;
        SenderAddress: Text;
        Body: Text;
        Subject: Text;
        Recepient: List of [Text];
    begin
        DisciplinaryCaseLines.Reset();
        DisciplinaryCaseLines.SetRange("Disciplinary No", DisciplinaryCaseHeader.No);
        if DisciplinaryCaseLines.FindSet then begin
            if Employee.Get(DisciplinaryCaseLines."Employee No") then begin
                Recepient.Add(Employee."E-Mail");
                Subject := 'DISCIPLINARY';
                Body := 'Test Mail';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
            end;
        end;
    end;

    Procedure UpdateDisciplinaryHRO("HRO Emp No": Code[20])
    Var
    Grievance: Record Grievances;
    DisciplinaryCaseHeader: Record "Disciplinary Case Header";
    begin
        DisciplinaryCaseHeader.Reset();
        DisciplinaryCaseHeader.SetFilter(Status,'=%1|=%2', DisciplinaryCaseHeader.Status::New,DisciplinaryCaseHeader.Status::Reported);
        if DisciplinaryCaseHeader.FindSet then begin
            repeat
               DisciplinaryCaseHeader.Validate("HRO Emp No","HRO Emp No");
               DisciplinaryCaseHeader.Modify(true);
            until DisciplinaryCaseHeader.Next() = 0;
        end;
        Grievance.Reset();
        Grievance.SetFilter(Status,'=%1|=%2', Grievance.Status::New,Grievance.Status::HRo);
        if Grievance.FindSet then begin
            repeat
               Grievance.Validate("HRO Emp No","HRO Emp No");
               Grievance.Modify(true);
            until Grievance.Next() = 0;
        end;
    end;
}

