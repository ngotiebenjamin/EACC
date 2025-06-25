codeunit 52203497 "Employee Management"
{
    trigger OnRun()
    begin

    end;

    Procedure ValidateUser(VarUserId:Code[50]):Boolean
    var
        UserSetup: Record "User Setup";
        Emp: Record "Employee";
    begin
       if UserSetup.Get(varUserId) then begin
            if Emp.Get(UserSetup."Employee No.") then begin
                if Emp."Employee Status" = Emp."Employee Status"::Active then begin
                    exit(true);
                end else begin
                    exit(false);
                end;
            end else begin
                exit(false);
            end;
       end;
      
    end;
    Procedure GetEmployeeNo(VarUserId:Code[50]):BigText
    var
        UserSetup: Record "User Setup";
        Emp: Record "Employee";
        PortalFactory: Codeunit "Portal Factory";
         ResponseCode: Code[10]; ResponseMessage: BigText;
    begin
        Clear(ResponseCode);
        Clear(ResponseMessage);
         if UserSetup.Get(varUserId) then begin
                if Emp.Get(UserSetup."Employee No.") then begin
                 //exit(Emp."No.");
                 PortalFactory.GetEmployeeProfile(Emp."No.",ResponseCode,ResponseMessage);
                    exit(ResponseMessage);
                end else begin
                 exit(ResponseMessage);
                end;
         end;
         exit(ResponseMessage);
     end;

     Procedure ReliverHasLeavePlan(LeaveApplicationNo:Code[20]):Text
     var
     LeaveApplication: Record "Leave Application";
     HRLeave: Codeunit "HR Leave Jnl Management";
     begin
        LeaveApplication.Get(LeaveApplicationNo);
        exit(HRLeave.CheckRelieverHasLeavePlan(LeaveApplication));
     end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", IanOnAfterReleaseEmployee, '', false, false)]
    procedure IanOnAfterReleaseEmployee(var Employee: Record Employee)
    begin
        NotifyICTAdminFinance(Employee);
    end;

    local Procedure NotifyICTAdminFinance(Emp: Record Employee)
    var
        DimensionValue: Record "Dimension Value";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Subject: Text;
        Body: Text;
        ToRecepient: Text;
        Mail: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        Empl: Record Employee;
        Factory: Codeunit IanSoftFactory;
    begin
        if not GeneralLedgerSetup.Get() then
            exit;

        DimensionValue.Reset();
        DimensionValue.SetRange("Dimension Code", GeneralLedgerSetup."Shortcut Dimension 2 Code");
        DimensionValue.SetFilter("Code", '%1|%2|%3|%4', 'ICT', 'ADM', 'FAD', Emp."Global Dimension 2 Code");
        if DimensionValue.FindSet() then begin
            repeat
                if Empl.Get(DimensionValue."Headed By") then begin
                    if Empl."Company E-Mail" = '' then begin
                        Subject := 'New Employee Notification ' + Emp.FullName();
                        Body := 'Dear ' + Empl.FullName() + ',<br> <br>';
                        Body += 'Employee ' + Emp.FullName() + ' has been onboarded successfully and assigned the following Employee No: ' + Emp."No." + '.<br>';
                        Body += 'Please ensure that all necessary arrangements are made for the new employee.<br><br>';
                        Body += Factory.GetHRMailFooter(true);
                        ToRecepient := Empl."Company E-Mail";
                        EmailMessage.Create(ToRecepient, Subject, Body, true);
                        Mail.Send(EmailMessage);
                    end;
                end;
            until DimensionValue.Next() = 0;
        end;
    end;
}
