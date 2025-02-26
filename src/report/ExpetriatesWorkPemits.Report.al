report 52203484 "Expetriates Work Pemits"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Expetriates Work Pemits.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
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
            column(GratuityAmount; GratuityAmount)
            {
            }
            column(FullName_Employee; Employee."Full Name")
            {
            }
            column(No_Employee; Employee."No.")
            {
            }
            dataitem("Work Permits"; "Work Permits")
            {
                DataItemLink = "Employee No" = FIELD("No.");
                column(EmployeeNo_WorkPermits; "Work Permits"."Employee No")
                {
                }
                column(PermitNo_WorkPermits; "Work Permits"."Permit No")
                {
                }
                column(DateofIssue_WorkPermits; "Work Permits"."Date of Issue")
                {
                }
                column(ExpiryDate_WorkPermits; "Work Permits"."Expiry Date")
                {
                }
                column(RenewalDate_WorkPermits; "Work Permits"."Renewal Date")
                {
                }
                column(PermitType_WorkPermits; "Work Permits"."Permit Type")
                {
                }
                column(FileNumber_WorkPermits; "Work Permits"."File Number")
                {
                }
                column(PermitStatus_WorkPermits; "Work Permits"."Permit Status")
                {
                }
                column(EffectiveDate_WorkPermits; "Work Permits"."Effective Date")
                {
                }
                column(PassportNumber_WorkPermits; "Work Permits"."Passport Number")
                {
                }
            }
            dataitem("Dependants Work Permit"; "Dependants Work Permit")
            {
                DataItemLink = "Employee No" = FIELD("No.");
                column(DependantName_DependantsWorkPermit; "Dependants Work Permit"."Dependant Name")
                {
                }
                column(DependantLineNo_DependantsWorkPermit; "Dependants Work Permit"."Dependant Line No")
                {
                }
                column(LineNo_DependantsWorkPermit; "Dependants Work Permit"."Line No")
                {
                }
                column(EmployeeNo_DependantsWorkPermit; "Dependants Work Permit"."Employee No")
                {
                }
                column(Nationality_DependantsWorkPermit; "Dependants Work Permit".Nationality)
                {
                }
                column(PermitNo_DependantsWorkPermit; "Dependants Work Permit"."Permit No")
                {
                }
                column(FileNo_DependantsWorkPermit; "Dependants Work Permit"."File No")
                {
                }
                column(EffectiveDate_DependantsWorkPermit; "Dependants Work Permit"."Effective Date")
                {
                }
                column(ExpiryDate_DependantsWorkPermit; "Dependants Work Permit"."Expiry Date")
                {
                }
                column(RenewalDate_DependantsWorkPermit; "Dependants Work Permit"."Renewal Date")
                {
                }
                column(Status_DependantsWorkPermit; "Dependants Work Permit".Status)
                {
                }
                column(DateofIssue_DependantsWorkPermit; "Dependants Work Permit"."Date of Issue")
                {
                }
                column(PermitType_DependantsWorkPermit; "Dependants Work Permit"."Permit Type")
                {
                }
                column(PassportNumber_DependantsWorkPermit; "Dependants Work Permit"."Passport Number")
                {
                }
            }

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

    var
        CompanyInformation: Record "Company Information";
        PeriodYear: Integer;
        GratuityAmount: Decimal;
        PayrollPeriods: Record "Payroll Periods";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
}

