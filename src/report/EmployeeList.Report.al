report 52203461 "Employee List"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee List.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = WHERE(Status = CONST(Active));
            RequestFilterFields = "No.", "Employment Date", "Active Contract Code", "Contract Start Date", "Contract End Date", Title;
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
            column(No_Employee; Employee."No.")
            {
            }
            column(FullName_Employee; Employee."Full Name")
            {
            }
            column(EmploymentDate_Employee; Employee."Employment Date")
            {
            }
            column(NationalID_Employee; Employee."National ID")
            {
            }
            column(NHIFNumber_Employee; Employee."NHIF Number")
            {
            }
            column(NSSFNumber_Employee; Employee."NSSF Number")
            {
            }
            column(KRANumber_Employee; Employee."KRA Number")
            {
            }
            column(ReportFilters; ReportFilters)
            {
            }
            column(Grade_Employee; Employee.Grade)
            {
            }
            column(Pointer_Employee; Employee.Pointer)
            {
            }
            column(GlobalDimension2Code_Employee; Employee."Department Name")
            {
            }
            column(ContractStartDate_Employee; Employee."Contract Start Date")
            {
            }
            column(ContractEndDate_Employee; Employee."Contract End Date")
            {
            }
            column(CostCenterCode_Employee; Employee."Cost Center Code")
            {
            }
            column(PayrollScale_Employee; Employee."Payroll Scale")
            {
            }
            column(JobDescription_Employee; Employee."Job Description")
            {
            }
            column(Gender_Employee; Employee.Gender)
            {
            }
            column(Supervisor; Supervisor)
            {
            }
            column(TypeofEmployee_Employee; Employee."Type of Employee")
            {
            }
            column(EmployeeCategory_Employee; Employee."Employee Category")
            {
            }
            column(EmplymtContractCode_Employee; Employee."Emplymt. Contract Code")
            {
            }
            column(GrantApproverName_Employee; Employee."Grant Approver Name")
            {
            }
            column(Grant; Grant)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Supervisor := '';
                if EmployeeRec.Get(Employee."Manager No.") then
                    Supervisor := EmployeeRec."Full Name";

                Grant := '';

                EmployeeContractDetails.Reset();
                EmployeeContractDetails.SetRange("Employee No", Employee."No.");
                EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
                if EmployeeContractDetails.FindFirst() then begin
                    Grant := '';
                    EmployeeDonors.Reset();
                    //EmployeeDonors.SETRANGE("Contract Code",EmployeeContractDetails."Contract Code");
                    EmployeeDonors.SetRange("Employee No", EmployeeContractDetails."Employee No");
                    EmployeeDonors.SetRange("Contract Line No", EmployeeContractDetails."Line No");
                    if EmployeeDonors.FindSet then begin
                        Grant := '';
                        repeat
                            Grant += EmployeeDonors."Donor Code" + ' : ' + Format(EmployeeDonors.Percentage) + '% & ';
                        until EmployeeDonors.Next = 0;
                        if Grant <> '' then
                            Grant := DelStr(Grant, StrLen(Grant) - 1, 1);
                    end;
                end;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
                ReportFilters := Employee.GetFilters;
            end;
        }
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

    trigger OnPreReport()
    begin
        ReportFilters := Employee.GetFilters;
    end;

    var
        CompanyInformation: Record "Company Information";
        ReportFilters: Text;
        Supervisor: Text;
        EmployeeRec: Record Employee;
        Grant: Text;
        EmployeeContractDetails: Record "Employee Contract Details";
        EmployeeDonors: Record "Employee Donors";
}

