report 52203434 "Clearance Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Clearance Report.rdlc';

    dataset
    {
        dataitem("Exit Clearance Form"; "Exit Clearance Form")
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
            column(FormNo_ExitClearanceForm; "Exit Clearance Form"."Form No")
            {
            }
            column(ExitNo_ExitClearanceForm; "Exit Clearance Form"."Exit No")
            {
            }
            column(EmployeeNo_ExitClearanceForm; "Exit Clearance Form"."Employee No")
            {
            }
            column(EmployeeName_ExitClearanceForm; "Exit Clearance Form"."Employee Name")
            {
            }
            column(GlobalDimension1Code_ExitClearanceForm; "Exit Clearance Form"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_ExitClearanceForm; "Exit Clearance Form"."Global Dimension 2 Code")
            {
            }
            column(GlobalDimension3Code_ExitClearanceForm; "Exit Clearance Form"."Global Dimension 3 Code")
            {
            }
            column(GlobalDimension4Code_ExitClearanceForm; "Exit Clearance Form"."Global Dimension 4 Code")
            {
            }
            column(CreatedOn_ExitClearanceForm; "Exit Clearance Form"."Created On")
            {
            }
            column(CreatedBy_ExitClearanceForm; "Exit Clearance Form"."Created By")
            {
            }
            column(ActionID_ExitClearanceForm; "Exit Clearance Form"."Action ID")
            {
            }
            column(ResponsibleEmployee_ExitClearanceForm; "Exit Clearance Form"."Responsible Employee")
            {
            }
            column(IctUnpaid_ExitClearanceForm; "Exit Clearance Form"."Ict Unpaid")
            {
            }
            column(LibraryUnpaid_ExitClearanceForm; "Exit Clearance Form"."Library Unpaid")
            {
            }
            column(LabUnpaid_ExitClearanceForm; "Exit Clearance Form"."Lab Unpaid")
            {
            }
            column(SecurityUnclearedItem_ExitClearanceForm; "Exit Clearance Form"."Security Uncleared Item")
            {
            }
            column(PayrollUnclearedItems_ExitClearanceForm; "Exit Clearance Form"."Payroll Uncleared Items")
            {
            }
            column(PersonalAccountUncleared_ExitClearanceForm; "Exit Clearance Form"."Personal Account Uncleared")
            {
            }
            column(ArchivesUnclearedItems_ExitClearanceForm; "Exit Clearance Form"."Archives Uncleared Items")
            {
            }
            column(ClearingEmployee_ExitClearanceForm; "Exit Clearance Form"."Clearing Employee")
            {
            }
            column(TrainingDues_ExitClearanceForm; "Exit Clearance Form"."Training Dues")
            {
            }
            column(HODComments_ExitClearanceForm; "Exit Clearance Form"."HOD Comments")
            {
            }
            column(EDComments_ExitClearanceForm; "Exit Clearance Form"."ED Comments")
            {
            }
            column(HRComments_ExitClearanceForm; "Exit Clearance Form"."HR Comments")
            {
            }
            column(DateofExit_ExitClearanceForm; "Exit Clearance Form"."Date of Exit")
            {
            }
            column(ContractEndDate_ExitClearanceForm; "Exit Clearance Form"."Contract End Date")
            {
            }
            column(LastExitDate; LastExitDate)
            {
            }
            column(TypeOfExit; TypeOfExit)
            {
            }
            dataitem("Employee Clearing Staff"; "Employee Clearing Staff")
            {
                DataItemLink = "Form No" = FIELD("Form No"), "Employee No" = FIELD("Employee No");
                column(ExitNo_EmployeeClearingStaff; "Employee Clearing Staff"."Exit No")
                {
                }
                column(FormNo_EmployeeClearingStaff; "Employee Clearing Staff"."Form No")
                {
                }
                column(EmployeeNo_EmployeeClearingStaff; "Employee Clearing Staff"."Employee No")
                {
                }
                column(ClearingEmployee_EmployeeClearingStaff; "Employee Clearing Staff"."Clearing Employee")
                {
                }
                column(Section_EmployeeClearingStaff; "Employee Clearing Staff".Section)
                {
                }
                column(Status_EmployeeClearingStaff; "Employee Clearing Staff".Status)
                {
                }
                column(Substitute_EmployeeClearingStaff; "Employee Clearing Staff".Substitute)
                {
                }
                column(Sequence_EmployeeClearingStaff; "Employee Clearing Staff".Sequence)
                {
                }
                column(ClearingEmployeeName_EmployeeClearingStaff; "Employee Clearing Staff"."Clearing Employee Name")
                {
                }
                column(DateCleared_EmployeeClearingStaff; "Employee Clearing Staff"."Date Cleared")
                {
                }
                column(ItemWorth_EmployeeClearingStaff; "Employee Clearing Staff"."Item Worth")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                EmployeeExit.Get("Exit Clearance Form"."Exit No");
                LastExitDate := EmployeeExit."Date of Exit";
                TypeOfExit := EmployeeExit."Reason Description";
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

    var
        CompanyInformation: Record "Company Information";
        PeriodYear: Integer;
        GratuityAmount: Decimal;
        PayrollPeriods: Record "Payroll Periods";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        TypeOfExit: Text;
        LastExitDate: Date;
        EmployeeExit: Record "Employee Exit";
}

