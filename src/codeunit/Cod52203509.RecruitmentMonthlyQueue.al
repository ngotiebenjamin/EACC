codeunit 52203509 "Recruitment Monthly Queue"
{
    trigger OnRun()
    begin
        CheckVacantPositionsinDept();
    end;

     local Procedure CheckVacantPositionsinDept()
    var
    GLSetup: Record "General Ledger Setup";
    DimensionValues: Record "Dimension Value";
    VacantPosition: Integer;
    begin
        GLSetup.Get();
        DimensionValues.Reset();
        DimensionValues.SetRange("Dimension Code", GLSetup."Shortcut Dimension 2 Code");
        DimensionValues.SetRange("Blocked", false);
        if DimensionValues.FindSet() then
            repeat
            VacantPosition := 0;
                    if not HasVacantPositions(DimensionValues."Dimension Code",DimensionValues.Code, DimensionValues.Establishment, VacantPosition) then begin
                        NotifyHeadonVacantPosition(DimensionValues, VacantPosition);
                    end;
            until DimensionValues.Next() = 0;

    end;

    local Procedure NotifyHeadonVacantPosition(DimensionValues: Record "Dimension Value"; VacantPosition: Integer)
    var
        Emp: Record Employee;
       EmailMessage: Codeunit "Email Message";
        Mail: Codeunit Email;
        ToRecepient: List of [Text];
        CCRecepient: List of [Text];
        BCCRecepient: List of [Text];
        Subject: Text;
        Body: Text;
        DimensionCode: Text;
        Factory: Codeunit IanSoftFactory;
        begin
            DimensionCode := DimensionValues."Dimension Code";
            DimensionCode := DimensionCode.ToLower();
            Clear(ToRecepient);
            Clear(CCRecepient);
            Clear(BCCRecepient);
            if DimensionValues."Headed By" = '' then
                exit;
            Emp.Get(DimensionValues."Headed By");
            ToRecepient.Add(Emp."Company E-Mail");
            if Emp."Company E-Mail" = '' then
                exit;
            Subject := StrSubstNo('Vacant Position Notification for %1', DimensionValues.Name);
            Body := StrSubstNo('Dear %1,<br>', Emp.FullName());
            Body +=StrSubstNo('This is to notify you that there is  %1 vacant position in your %3 : %2', VacantPosition, DimensionValues.Name,DimensionCode);
            Body += '<br> Please make arrangements to fill the vacant positions as soon as possible.';
            Body += Factory.GetHRMailFooter(true);
            EmailMessage.Create(ToRecepient, Subject, Body,true);
            Mail.Send(EmailMessage);
        end;

    local Procedure HasVacantPositions(DimensionCode: Code[20];DimensionValue:Code[20];Establishment: Integer;Var VacantPosition:Integer):Boolean
    var
    DimensionValues: Record "Dimension Value";
    OccupiedPosition: Integer;
    begin
        if Establishment <= 0 then
            exit(false);
        OccupiedPosition := DimensionValues.NoofStaff(DimensionCode, DimensionValue);
        if  OccupiedPosition  < Establishment then begin
            VacantPosition := Establishment - OccupiedPosition ;
            exit(true);
        end;
        exit(false);
    end;
}
