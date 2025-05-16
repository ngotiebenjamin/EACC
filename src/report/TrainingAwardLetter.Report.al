report 52203584 "Training Award Letter"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Training Award Letter.rdl';

    dataset
    {
        dataitem("Training Application"; "Training Application")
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
            column(Grant; Grant)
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
            column(AllowedToExceedAmount_TrainingApplication; "Training Application"."Allowed To Exceed Amount")
            {
            }
            column(Venue_TrainingApplication; "Training Application".Venue)
            {
            }
            column(ReasonForTraining_TrainingApplication; "Training Application"."Reason For Training")
            {
            }

            trigger OnAfterGetRecord()
            begin
                TrainingGrants.Reset();
                TrainingGrants.SetRange("Application No", "Training Application"."Application No");
                if TrainingGrants.FindFirst() then
                    Grant := TrainingGrants."Donor Name";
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
        Salary: Decimal;
        Grant: Text;
        RequisitionDonors: Record "Requisition Donors";
        TrainingGrants: Record "Training Grants";
}

