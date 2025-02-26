report 52203441 "Delete Records"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Delete Records.rdlc';

    dataset
    {
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        // EmployeeContractDetails.DELETEALL;
        // LeaveAdjustmentHeader.DELETEALL;
        // LeaveAdjustmentLine.DELETEALL;
        // LeaveApplication.DELETEALL;
        // LeaveCalendar.DELETEALL;
        // LeaveLedgerEntries.DELETEALL;
        // LeavePlanLines.DELETEALL;
        // leaveRecall.DELETEALL;
        // LeaveRegister.DELETEALL;
        // EmployeeAppraisalBehaviour.DELETEALL;
        // EmployeeAppraisalCompetence.DELETEALL;
        // EmployeeAppraisalKPIs.DELETEALL;
        // EmployeeAppraisalKRAs.DELETEALL;
        EmployeeBeneficiaries.DeleteAll;
        // EmployeeBeneficiariesChange.DELETEALL;
        // EmployeeChangeRequest.DELETEALL;
        // EmployeeDepandants.DELETEALL;
        // EmployeeDepandantsChange.DELETEALL;
        // EmployeeDonors.DELETEALL;
        // EmployeeEmergencyContacts.DELETEALL;
        // EmployeeEmergencyContactsCH.DELETEALL;
        // EmployeeOvertimeApplication.DELETEALL;
        // OvertimeLines.DELETEALL;
        // EmployeeRelative.DELETEALL;
        // EmployeeRelativeChange.DELETEALL;
        // ContractChangeLines.DELETEALL;
        // EmployeeWorkHistory.DELETEALL;
        // EmployeeWorkHistoryCH.DELETEALL;
        // EmployeeProffesionalBodies.DELETEALL;
        // EmployeeProffesionalBodiesC.DELETEALL;
        // PayrollEmployeeTransaction.DELETEALL;
        // PayrollEmployerTransaction.DELETEALL;
        // PayrollPeriodTransaction.DELETEALL;
        // PayrollTransactionCode.DELETEALL;
        // AppraisalHeader.DELETEALL;
        // RequestHeader.DELETEALL;
        // PayrollPeriods.DELETEALL;


        Employee.Reset();
        Employee.SetFilter("Full Name", '=%1', '');
        if Employee.FindSet then
            Employee.DeleteAll;
    end;

    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        TextFound: Text;
        NewPointer: Code[10];
        EmployeeContractDetails: Record "Employee Contract Details";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayrollEmployerTransaction: Record "Payroll Employer Transaction";
        EmployeeDonors: Record "Employee Donors";
        NewEmployeeDonors: Record "New Employee Donors";
        EmployeeChangeRequest: Record "Employee Change Request";
        MiscArticle: Record "Misc. Article";
        PayrollPeriods: Record "Payroll Periods";
        LeaveCalendar: Record "Leave Calendar";
        LeaveApplication: Record "leave Application";
        Employee: Record Employee;
        EmployeeDepandants: Record "Employee Depandants";
        EmployeeEmergencyContacts: Record "Employee Emergency Contacts";
        EmployeeWorkHistory: Record "Employee Work History";
        EmployeeProffesionalBodies: Record "Employee Proffesional Bodies";
        EmployeeBeneficiaries: Record "Employee Beneficiaries";
        MiscArticleInformation: Record "Misc. Article Information";
        EmployeeDepandantsChange: Record "Employee Depandants Change";
        MiscArticleInformationCH: Record "Misc. Article Information CH";
        EmployeeBeneficiariesChange: Record "Employee Beneficiaries Change";
        EmployeeEmergencyContactsCH: Record "Employee Emergency Contacts CH";
        EmployeeProffesionalBodiesC: Record "Employee Proffesional Bodies C";
        EmployeeWorkHistoryCH: Record "Employee Work History CH";
        ContractChangeLines: Record "Contract Change Lines";
        RequestHeader: Record "Request Header";
        EmployeeOvertimeApplication: Record "Employee Overtime Application";
        OvertimeLines: Record "Overtime Lines";
        leaveRecall: Record "leave Recall";
        LeavePlan: Record "Leave Plan";
        LeavePlanLines: Record "Leave Plan Lines";
        LeaveLedgerEntries: Record "Leave Ledger Entries";
        LeaveAdjustmentHeader: Record "Leave Adjustment Header";
        LeaveAdjustmentLine: Record "Leave Adjustment Line";
        LeaveRegister: Record "Leave Register";
        AppraisalHeader: Record "Appraisal Header";
        EmployeeAppraisalKRAs: Record "Employee Appraisal KRAs";
        EmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
        EmployeeAppraisalCompetence: Record "Employee Appraisal Competence";
        EmployeeAppraisalBehaviour: Record "Employee Appraisal Behaviour";
        AreasofFurtherDevelopment: Record "Areas of Further Development";
        WeaknessDevelopmentPlan: Record "Weakness Development Plan";
        EmployeeRelative: Record "Employee Relative";
        EmployeeRelativeChange: Record "Employee Relative Change";
}

