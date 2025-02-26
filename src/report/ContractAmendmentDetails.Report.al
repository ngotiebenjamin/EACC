report 52203436 "Contract Amendment Details"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Contract Amendment Details.rdlc';

    dataset
    {
        dataitem("Contract Change Request"; "Contract Change Request")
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
            column(CompanyLocation; CompanyInformation."Location Code")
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
            column(ChangeNo_ContractChangeRequest; "Contract Change Request"."Change No")
            {
            }
            column(EmployeeNo_ContractChangeRequest; "Contract Change Request"."Employee No")
            {
            }
            column(EmployeeName_ContractChangeRequest; "Contract Change Request"."Employee Name")
            {
            }
            column(Status_ContractChangeRequest; "Contract Change Request".Status)
            {
            }
            dataitem("C.Employee Contract Details"; "C.Employee Contract Details")
            {
                DataItemLink = "Change No." = FIELD("Change No");
                column(EmployeeNo_CEmployeeContractDetails; "C.Employee Contract Details"."Employee No")
                {
                }
                column(EmployeeName_CEmployeeContractDetails; "C.Employee Contract Details"."Employee Name")
                {
                }
                column(ContractCode_CEmployeeContractDetails; "C.Employee Contract Details"."Contract Code")
                {
                }
                column(COntractDescription_CEmployeeContractDetails; "C.Employee Contract Details"."COntract Description")
                {
                }
                column(ContractPeriod_CEmployeeContractDetails; "C.Employee Contract Details"."Contract Period")
                {
                }
                column(ContractStartDate_CEmployeeContractDetails; "C.Employee Contract Details"."Contract Start Date")
                {
                }
                column(ContractEndDate_CEmployeeContractDetails; "C.Employee Contract Details"."Contract End Date")
                {
                }
                column(JobTitle_CEmployeeContractDetails; "C.Employee Contract Details"."Job Title")
                {
                }
                column(Grade_CEmployeeContractDetails; "C.Employee Contract Details".Grade)
                {
                }
                column(LineNo_CEmployeeContractDetails; "C.Employee Contract Details"."Line No")
                {
                }
                column(CurrentContract_CEmployeeContractDetails; "C.Employee Contract Details"."Current Contract")
                {
                }
                column(ChangeNo_CEmployeeContractDetails; "C.Employee Contract Details"."Change No.")
                {
                }
            }
            dataitem("C.Donor Allocation Details"; "C.Donor Allocation Details")
            {
                DataItemLink = "Change No" = FIELD("Change No");
                column(LineNo_CDonorAllocationDetails; "C.Donor Allocation Details"."Line No.")
                {
                }
                column(ContractLineNo_CDonorAllocationDetails; "C.Donor Allocation Details"."Contract Line No")
                {
                }
                column(EmployeeNo_CDonorAllocationDetails; "C.Donor Allocation Details"."Employee No")
                {
                }
                column(Donor_CDonorAllocationDetails; "C.Donor Allocation Details".Donor)
                {
                }
                column(EndDateofgrant_CDonorAllocationDetails; "C.Donor Allocation Details"."End Date of grant")
                {
                }
                column(EmployeeName_CDonorAllocationDetails; "C.Donor Allocation Details"."Employee Name")
                {
                }
                column(DonorName_CDonorAllocationDetails; "C.Donor Allocation Details"."Donor Name")
                {
                }
                column(Percentage_CDonorAllocationDetails; "C.Donor Allocation Details".Percentage)
                {
                }
                column(CurrentDonorDetails_CDonorAllocationDetails; "C.Donor Allocation Details"."Current Donor Details")
                {
                }
                column(ChangeNo_CDonorAllocationDetails; "C.Donor Allocation Details"."Change No")
                {
                }
                column(CLineNo_CDonorAllocationDetails; "C.Donor Allocation Details"."C. Line No")
                {
                }
            }
            dataitem("Approval Entry"; "Approval Entry")
            {
                DataItemLink = "Document No." = FIELD("Change No");
                column(ApproverID_ApprovalEntry; "Approval Entry"."Approver ID")
                {
                }
                column(DateTimeSentforApproval_ApprovalEntry; "Approval Entry"."Date-Time Sent for Approval")
                {
                }
                column(LastDateTimeModified_ApprovalEntry; "Approval Entry"."Last Date-Time Modified")
                {
                }
                column(EntryNo_ApprovalEntry; "Approval Entry"."Entry No.")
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
}

