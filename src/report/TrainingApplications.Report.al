report 52203583 "Training Applications"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Training Applications.rdl';

    dataset
    {
        dataitem("Training Application"; "Training Application")
        {
            RequestFilterFields = Division,Department,Trainer, Status;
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
            column(ApplicationNo_TrainingApplication; "Training Application"."Application No")
            {
            }
            column(DateofApplication_TrainingApplication; "Training Application"."Date of Application")
            {
            }
            column(CreatedBy_TrainingApplication; "Training Application"."Created By")
            {
            }
            column(CreatedOn_TrainingApplication; "Training Application"."Created On")
            {
            }
            column(NoSeries_TrainingApplication; "Training Application"."No. Series")
            {
            }
            column(TrainingCalender_TrainingApplication; "Training Application"."Training Calender")
            {
            }
            column(TrainingNeed_TrainingApplication; "Training Application"."Training Need")
            {
            }
            column(TrainingNeedDescription_TrainingApplication; "Training Application"."Training Need Description")
            {
            }
            column(Division_TrainingApplication; "Training Application".Division)
            {
            }
            column(EmployeeNo_TrainingApplication; "Training Application"."Employee No")
            {
            }
            column(EmployeeName_TrainingApplication; "Training Application"."Employee Name")
            {
            }
            column(Status_TrainingApplication; "Training Application".Status)
            {
            }
            column(StartDate_TrainingApplication; "Training Application"."Start Date")
            {
            }
            column(EndDate_TrainingApplication; "Training Application"."End Date")
            {
            }
            column(Period_TrainingApplication; "Training Application".Period)
            {
            }
            column(ExpectedCost_TrainingApplication; "Training Application"."Expected Cost")
            {
            }
            column(Trainer_TrainingApplication; "Training Application".Trainer)
            {
            }
            column(JobGroup_TrainingApplication; "Training Application"."Job Group")
            {
            }
            column(JobTitle_TrainingApplication; "Training Application"."Job Title")
            {
            }
            column(ExceedsExpectedTrainees_TrainingApplication; "Training Application"."Exceeds Expected Trainees")
            {
            }
            column(TrainingStartDate_TrainingApplication; "Training Application"."Training Start Date")
            {
            }
            column(Department_TrainingApplication; "Training Application".Department)
            {
            }
            column(CPDApprovedCost_TrainingApplication; "Training Application"."CPD Approved Cost")
            {
            }
            column(TotalCost_TrainingApplication; "Training Application"."Total Cost")
            {
            }
            column(HRONo_TrainingApplication; "Training Application"."HRO No")
            {
            }
            column(HROName_TrainingApplication; "Training Application"."HRO Name")
            {
            }
            column(LineManager_TrainingApplication; "Training Application"."Supervisor One")
            {
            }
            column(ManagerName_TrainingApplication; "Training Application"."Manager Name")
            {
            }
            column(ApprovalrejectionComments_TrainingApplication; "Training Application"."Approval rejection Comments")
            {
            }
            column(NatureofTraining_TrainingApplication; "Training Application"."Nature of Training")
            {
            }
            column(TrainingType_TrainingApplication; "Training Application"."Training Type")
            {
            }
            column(TrainingCategory_TrainingApplication; "Training Application"."Training Category")
            {
            }
            column(RecomendedAction_TrainingApplication; "Training Application"."Recomended Action")
            {
            }
            column(HROComments_TrainingApplication; "Training Application"."HRO Comments")
            {
            }
            column(LineManagerComments_TrainingApplication; "Training Application"."Supervisor One Comments")
            {
            }
            column(LineManagerRejectionComment_TrainingApplication; "Training Application"."SupervisorOne RejectionComment")
            {
            }
            dataitem(Employee; Employee)
            {
                DataItemLink = "No." = FIELD("Employee No");
                column(JobTitle_Employee; Employee."Job Description")
                {
                }
                column(DepartmentName_Employee; Employee."Department Name")
                {
                }
            }
            dataitem("Training Grants";"Training Grants")
            {
                DataItemLink = "Application No" = FIELD("Application No");
                column(DonorCode_TrainingGrants; "Training Grants"."Donor Code")
                {
                }
                column(DonorName_TrainingGrants; "Training Grants"."Donor Name")
                {
                }
                column(Percentage_TrainingGrants; "Training Grants".Percentage)
                {
                }
                column(LineNo_TrainingGrants; "Training Grants".LineNo)
                {
                }
            }
            dataitem("Training Cost Breakdown";"Training Cost Breakdown")
            {
                DataItemLink = "Application No" = FIELD("Application No");
                column(Amount_TrainingCostBreakdown; "Training Cost Breakdown".Amount)
                {
                }
                column(CostDescription_TrainingCostBreakdown; "Training Cost Breakdown"."Cost Description")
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

