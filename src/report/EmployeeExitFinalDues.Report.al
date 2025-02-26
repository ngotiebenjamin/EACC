report 52203455 "Employee Exit Final Dues"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Exit Final Dues.rdlc';

    dataset
    {
        dataitem("Employee Exit"; "Employee Exit")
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
            column(ExitNo_EmployeeExit; "Employee Exit"."Exit No")
            {
            }
            column(EmployeeNo_EmployeeExit; "Employee Exit"."Employee No")
            {
            }
            column(EmployeeName_EmployeeExit; "Employee Exit"."Employee Name")
            {
            }
            column(DateofExit_EmployeeExit; "Employee Exit"."Date of Exit")
            {
            }
            column(ReasonForExit_EmployeeExit; "Employee Exit"."Reason For Exit")
            {
            }
            column(Grade_EmployeeExit; "Employee Exit".Grade)
            {
            }
            column(GlobalDimension1Code_EmployeeExit; "Employee Exit"."Global Dimension 1 Code")
            {
            }
            column(Status_EmployeeExit; "Employee Exit".Status)
            {
            }
            column(NoSeries_EmployeeExit; "Employee Exit"."No. Series")
            {
            }
            column(CreatedBy_EmployeeExit; "Employee Exit"."Created By")
            {
            }
            column(CreatedOn_EmployeeExit; "Employee Exit"."Created On")
            {
            }
            column(InterviewConductedBy_EmployeeExit; "Employee Exit"."Interview Conducted By")
            {
            }
            column(NoticePeriod_EmployeeExit; "Employee Exit"."Notice Period")
            {
            }
            column(ReasonDescription_EmployeeExit; "Employee Exit"."Reason Description")
            {
            }
            column(JobTitle_EmployeeExit; "Employee Exit"."Job Title")
            {
            }
            column(JobDescription_EmployeeExit; "Employee Exit"."Job Description")
            {
            }
            column(PayrollGrade_EmployeeExit; "Employee Exit"."Payroll Grade")
            {
            }
            column(DateOfNotice_EmployeeExit; "Employee Exit"."Date Of Notice")
            {
            }
            column(ExpiryofNotice_EmployeeExit; "Employee Exit"."Expiry of Notice")
            {
            }
            column(NoticeFullyServed_EmployeeExit; "Employee Exit"."Notice Fully Served")
            {
            }
            column(ReasonsForNotServingNotice_EmployeeExit; "Employee Exit"."Reasons For Not Serving Notice")
            {
            }
            column(DateofExitInterview_EmployeeExit; "Employee Exit"."Date of Exit Interview")
            {
            }
            dataitem("Final Dues Calculation"; "Final Dues Calculation")
            {
                DataItemLink = "Exit No" = FIELD("Exit No");
                column(EmployeeNo_FinalDuesCalculation; "Final Dues Calculation"."Employee No.")
                {
                }
                column(ExitNo_FinalDuesCalculation; "Final Dues Calculation"."Exit No")
                {
                }
                column(LineNo_FinalDuesCalculation; "Final Dues Calculation"."Line No")
                {
                }
                column(Description_FinalDuesCalculation; "Final Dues Calculation".Description)
                {
                }
                column(Amount_FinalDuesCalculation; "Final Dues Calculation".Amount)
                {
                }
                column(IncludeinPayment_FinalDuesCalculation; "Final Dues Calculation"."Include in Payment")
                {
                }
            }
            dataitem("Lab Exit Form"; "Lab Exit Form")
            {
                column(Employeeno_LabExitForm; "Lab Exit Form"."Employee no")
                {
                }
                column(Exitno_LabExitForm; "Lab Exit Form"."Exit no")
                {
                }
                column(LineNo_LabExitForm; "Lab Exit Form"."Line No")
                {
                }
                column(LabItem_LabExitForm; "Lab Exit Form"."Lab Item")
                {
                }
                column(Returned_LabExitForm; "Lab Exit Form".Returned)
                {
                }
                column(Number_LabExitForm; "Lab Exit Form".Number)
                {
                }
                column(FormNo_LabExitForm; "Lab Exit Form"."Form No")
                {
                }
            }
            dataitem("Exit Company Assets"; "Exit Company Assets")
            {
                DataItemLink = "Exit no" = FIELD("Exit No");
                column(EmployeeNo_ExitCompanyAssets; "Exit Company Assets"."Employee No.")
                {
                }
                column(MiscArticleCode_ExitCompanyAssets; "Exit Company Assets"."Misc. Article Code")
                {
                }
                column(LineNo_ExitCompanyAssets; "Exit Company Assets"."Line No.")
                {
                }
                column(Description_ExitCompanyAssets; "Exit Company Assets".Description)
                {
                }
                column(FromDate_ExitCompanyAssets; "Exit Company Assets"."From Date")
                {
                }
                column(DateofReturn_ExitCompanyAssets; "Exit Company Assets"."Date of Return")
                {
                }
                column(InUse_ExitCompanyAssets; "Exit Company Assets"."In Use")
                {
                }
                column(Comment_ExitCompanyAssets; "Exit Company Assets".Comment)
                {
                }
                column(SerialNo_ExitCompanyAssets; "Exit Company Assets"."Serial No.")
                {
                }
                column(AssetNumber_ExitCompanyAssets; "Exit Company Assets"."Asset Number")
                {
                }
                column(Condition_ExitCompanyAssets; "Exit Company Assets".Condition)
                {
                }
                column(Exitno_ExitCompanyAssets; "Exit Company Assets"."Exit no")
                {
                }
                column(Returned_ExitCompanyAssets; "Exit Company Assets".Returned)
                {
                }
                column(ValueonReturn_ExitCompanyAssets; "Exit Company Assets"."Value on Return")
                {
                }
            }
            dataitem("ICT Exit Form"; "ICT Exit Form")
            {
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
}

