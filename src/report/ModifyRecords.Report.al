report 52203523 "Modify Records"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Modify Records.rdlc';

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
    var
        HasTwo: Boolean;
    begin
        User.Reset();
        if User.FindSet then begin
            ProgressWindow.Open('Limiting ######1######################');
            repeat
                if not (User."User Name" in ['KWTRP\SVC-HRMCN01', 'KWTRP\SVC-HRMCN02', 'KWTRP\DKIMANZI',
                                             'KWTRP\ERUTTO', 'KWTRP\RSANG', 'KWTRP\NMBUGUA', 'KWTRP\HONDATTO', 'KWTRP\JMAHENIA',
                                             'KWTRP\SVC-HRMISADMIN', 'KWTRP\SORONJE']) then begin
                    ProgressWindow.Update(1, User."User Name");
                    User."License Type" := User."License Type"::"Limited User";
                    User.State := User.State::Disabled;
                    User.Modify;
                end;
            until User.Next = 0;
            ProgressWindow.Close;
        end;
    end;

    var
        SalaryScalePointers: Record "Salary Scale Pointers";
        UserSetup: Record "User Setup";
        EmployeeChangeRequest: Record "Employee Change Request";
        EmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
        EmployeeAppraisalKRAs: Record "Employee Appraisal KRAs";
        ProgressWindow: Dialog;
        EmployeeDonors: Record "Employee Donors";
        EmployeeContractDetails: Record "Employee Contract Details";
        EmployeeDonors1: Record "Employee Donors";
        EmployeeDonors2: Record "Employee Donors";
        KenyaBankCodes: Record "Kenya Bank Codes";
        KenyaBankBranches: Record "Kenya Bank Branches";
        Employee: Record Employee;
        AcademicTraining: Record "Academic Training";
        LeaveLedgerEntries: Record "Leave Ledger Entries";
        User: Record User;
}

