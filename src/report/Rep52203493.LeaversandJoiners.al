report 52203493 "Leavers and Joiners"
{
    Caption = 'Leavers and Joiners';
    DefaultLayout = RDLC;
    RDLCLayout = './ssrs/LeaversandJoiners.rdl';
    dataset
    {
        dataitem(ContractChangeLines; "Contract Change Lines")
        {

            column(CompanyName; CompanyInformation.Name)
            {
            }
            column(CompanyPicture; CompanyInformation.Picture)
            {
            }
            column(CompanyAddress; CompanyInformation.Address)
            {
            }
            column(CompanyPhone; CompanyInformation."Phone No.")
            {
            }
            column(CompanyLocation; CompanyInformation.Location)
            {
            }
            column(CompanyEmail; CompanyInformation."E-Mail")
            {
            }
            column(CompanyWebsite; CompanyInformation."E-Mail")
            {
            }
            column(CompanyPostCode; CompanyInformation."Post Code")
            {
            }
            column(ReportFilters; RequestHeaderFilters)
            {
            }
            column(ContractCode; "Contract Code")
            {
            }
            column(ContractDescription; "Contract Description")
            {
            }
            column(ContractEndDate; "Contract End Date")
            {
            }
            column(ContractStartDate; "Contract Start Date")
            {
            }
            column(ContractPeriod; "Contract Period")
            {
            }
            column(ContractStatus; "Contract Status")
            {
            }
            column(EmployeeName; "Employee Name")
            {
            }
            column(EmployeeNo; "Employee No")
            {
            }
            column(EmployeeTitle; "Employee Title")
            {
            }
            column(Grade; Grade)
            {
            }
            column(JobCode; "Job Code")
            {
            }
            column(JobTitle; "Job Title")
            {
            }
            column(LineManager; "Supervisor One")
            {
            }
            column(ManagerName; "Manager Name")
            {
            }
            column(NewSalary; "New Salary")
            {
            }
            column(NoticePeriod; "Notice Period")
            {
            }
            column(PayrollScale; "Payroll Scale")
            {
            }
            column(Pointer; Pointer)
            {
            }
            column(ProbationNoticePeriod; "Probation Notice Period")
            {
            }
            column(ProbationPeriod; "Probation Period")
            {
            }
            column(Salary; Salary)
            {
            }
            column(CurrentContract; "Current Contract")
            {
            }
            column(Department; Department)
            {
            }
            column(LineNo; "Line No")
            {
            }
            column(Status; Status)
            {
            }
            column(Dept; Dept)
            {

            }
            column(JobTitleDesc; JobTitle)
            {

            }
            dataitem("Employee Change Request"; "Employee Change Request")
            {
                DataItemLink = "No." = field("Change No");
                column(Nature_of_Change; "Nature of Change")
                {

                }
            }
            trigger OnAfterGetRecord()
            begin
                JobTitle := '';
                Dept := '';
                if Emp.Get("Employee No") then begin
                    Dept := Emp."Department Name";
                    JobTitle := Emp."Job Description";
                end;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var
        Dept: Text;
        Emp: Record Employee;
        JobTitle: Text;
        CompanyInformation: Record "Company Information";
        RequestHeaderFilters: Text;
}
