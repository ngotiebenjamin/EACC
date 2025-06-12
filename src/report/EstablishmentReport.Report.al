report 52203482 "Establishment Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Establishment Report.rdl';

    dataset
    {
        dataitem("Dimension Value"; "Dimension Value")
        {
            RequestFilterFields = "Dimension Code", "Code";
            DataItemTableView = sorting("Code","Global Dimension No.") where(Blocked = const(False));
            column(CompanyPicture; CompanyInfo.Picture)
            {

            }
            column(CompanyAddress1; CompanyAddr[1])
            {
            }
            column(CompanyAddress2; CompanyAddr[2])
            {
            }
            column(CompanyAddress3; CompanyAddr[3])
            {
            }
            column(CompanyAddress4; CompanyAddr[4])
            {
            }
            column(CompanyAddress5; CompanyAddr[5])
            {
            }
            column(CompanyAddress6; CompanyAddr[6])
            {
            }
            column(CompanyAddress7; CompanyAddr[7])
            {
            }
            column(CompanyAddress8; CompanyAddr[8])
            {
            }
            column(CompanyName; CompanyInformation.Name)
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
            column(Dimension_Code; "Dimension Code")
            {
            }
            column(Code; "Dimension Value".Code)
            {
            }
            column(Name; Name)
            {
            }
            column(MaxNoofEmployees_DimensionValue; "Dimension Value"."Max No. of Employees")
            {
            }
            column(MinimumNoofEmployees_DimensionValue; "Dimension Value"."Minimum No. of Employees")
            {
            }
            column(Name_DimensionValue; "Dimension Value".Name)
            {
            }
            column(ReportFilters; ReportFilters)
            {
            }
            column(VacantPosition; VacantPosition)
            {
            }
            column(NoEmployees; NoEmployees)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Dimension.Reset();
                Dimension.SetRange(Code, "Dimension Value"."Dimension Code");
                Dimension.SetRange(Blocked, false);
                if not Dimension.FindFirst then
                    CurrReport.Skip();
                NoEmployees := 0;
                VacantPosition := 0;
                Employee.Reset();
                Employee.SetRange("Global Dimension 1 Code", "Dimension Value".Code);
                if Employee.FindSet then
                    NoEmployees := Employee.Count;

                VacantPosition := "Dimension Value"."Max No. of Employees" - NoEmployees;
                if VacantPosition < 0 then
                    VacantPosition := 0;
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
        ReportFilters := "Dimension Value".GetFilters;
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;

    var
        CompanyInformation: Record "Company Information";
        ReportFilters: Text;
        HRDates: Codeunit "HR Dates";
        YearsToRetirement: Text;
        Age: Text;
        HumanResourceCommentLine: Record "Human Resource Comment Line";
        HumanResSetup: Record "Human Resources Setup";
        VacantPosition: Integer;
        Employee: Record Employee;
        NoEmployees: Integer;
        Dimension: Record Dimension;
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyInfo: Record "Company Information";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
}

