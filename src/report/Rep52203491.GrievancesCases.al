report 52203491 "Grievances Cases"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Grievances Cases.rdlc';

    dataset
    {
        dataitem(Grievances; Grievances)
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
            column(No_Grievances; Grievances.No)
            {
            }
            column(EmployeeNo_Grievances; Grievances."Employee No")
            {
            }
            column(EmployeeName_Grievances; Grievances."Employee Name")
            {
            }
            column(GrievanceAgainst_Grievances; Grievances."Grievance  Against")
            {
            }
            column(Name_Grievances; Grievances.Name)
            {
            }
            column(Dateofgrievance_Grievances; Grievances."Date of grievance")
            {
            }
            column(GrievanceType_Grievances; Grievances."Grievance Type")
            {
            }
            column(GrievanceDescription_Grievances; Grievances."Grievance Description")
            {
            }
            column(Witness_Grievances; Grievances.Witness)
            {
            }
            column(WitnessName_Grievances; Grievances."Witness Name")
            {
            }
            column(Status_Grievances; Grievances.Status)
            {
            }
            column(NoSeries_Grievances; Grievances."No. Series")
            {
            }
            column(CreatedBy_Grievances; Grievances."Created By")
            {
            }
            column(CreatedOn_Grievances; Grievances."Created On")
            {
            }
            column(LastModifiedBy_Grievances; Grievances."Last Modified By")
            {
            }
            column(LastModifiedOn_Grievances; Grievances."Last Modified On")
            {
            }
            column(HROUserId_Grievances; Grievances."HRO User Id")
            {
            }
            column(HROEmpNo_Grievances; Grievances."HRO Emp No")
            {
            }
            column(HROName_Grievances; Grievances."HRO Name")
            {
            }
            column(RejectionComments_Grievances; Grievances."Rejection Comments")
            {
            }
            column(HROFindings_Grievances; Grievances."HRO Findings")
            {
            }
            column(ComplaintClassification_Grievances; Grievances."Complaint Classification")
            {
            }
            column(EmployeeComments_Grievances; Grievances."Employee Comments")
            {
            }
            column(Severityofgrievance_Grievances; Grievances."Severity of grievance")
            {
            }
            column(WitnessType_Grievances; Grievances."Witness Type")
            {
            }
            column(HRMEmpNo_Grievances; Grievances."HRM Emp No")
            {
            }
            column(HRMEmpName_Grievances; Grievances."HRM Emp Name")
            {
            }
            column(HRMUserID_Grievances; Grievances."HRM User ID")
            {
            }
            column(HRMComment_Grievances; Grievances."HRM Comment")
            {
            }
            column(HRMRejectionComments_Grievances; Grievances."HRM Rejection Comments")
            {
            }
            column(HOHEmpNo_Grievances; Grievances."HOH Emp No")
            {
            }
            column(HOHEmployeeName_Grievances; Grievances."HOH Employee Name")
            {
            }
            column(HRMFindings_Grievances; Grievances."HRM Findings")
            {
            }
            column(HOHFindings_Grievances; Grievances."HOH Findings")
            {
            }
            dataitem(Employee; Employee)
            {
                DataItemLink = "No." = FIELD("Employee No");
                column(JobDescription_Employee; Employee."Job Description")
                {
                }
                column(DepartmentName_Employee; Employee."Department Name")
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
        JobGroup: Text;
        JobTitle: Text;
}

