report 52203450 "Employee Diversity List"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Diversity List.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "No.", "Employment Date", "Active Contract Code", "Contract Start Date", "Contract End Date", Title, "Type of Employee";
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
            column(SHIFNumber_Employee; Employee."SHIF Number")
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
            column(GlobalDimension1Code_Employee; Employee."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_Employee; Employee."Global Dimension 2 Code")
            {
            }
            column(GlobalDimension3Code_Employee; Employee."Global Dimension 3 Code")
            {
            }
            column(GlobalDimension4Code_Employee; Employee."Global Dimension 4 Code")
            {
            }
            column(GlobalDimension5Code_Employee; Employee."Global Dimension 5 Code")
            {
            }
            column(ContractStartDate_Employee; Employee."Contract Start Date")
            {
            }
            column(ContractEndDate_Employee; Employee."Contract End Date")
            {
            }
            column(Gender_Employee; Employee.Gender)
            {
            }
            column(CountryRegionCode_Employee; Employee."Country/Region Code")
            {
            }
            column(CountyofOrigin_Employee; Employee."County of Origin")
            {
            }
            column(EthnicOrigin_Employee; Employee."Ethnic Origin")
            {
            }
            column(DepartmentName_Employee; Employee."Department Name")
            {
            }
            column(JobDescription_Employee; Employee."Job Description")
            {
            }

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
}

