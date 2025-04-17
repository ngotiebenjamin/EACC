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
}
