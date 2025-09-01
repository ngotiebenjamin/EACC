report 52203588 "Training Needs From Appraisal"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Training Needs From Appraisal.rdlc';

    dataset
    {
        dataitem("Weakness Development Plan"; "Weakness Development Plan")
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
            column(LineNo_WeaknessDevelopmentPlan; "Weakness Development Plan"."Line No.")
            {
            }
            column(AppraisalNo_WeaknessDevelopmentPlan; "Weakness Development Plan"."Appraisal No.")
            {
            }
            column(EmployeeNo_WeaknessDevelopmentPlan; "Weakness Development Plan"."Employee No.")
            {
            }
            column(DevelopmentPlan_WeaknessDevelopmentPlan; "Weakness Development Plan"."Development Plan")
            {
            }
            column(WekanessLineNo_WeaknessDevelopmentPlan; "Weakness Development Plan"."Wekaness Line No.")
            {
            }
            column(TrainingCategory_WeaknessDevelopmentPlan; "Weakness Development Plan"."Training Category")
            {
            }
            column(ProposedTrainer_WeaknessDevelopmentPlan; "Weakness Development Plan"."Proposed Trainer")
            {
            }
            column(TrainingNeedDescription_WeaknessDevelopmentPlan; "Weakness Development Plan"."Training Need Description")
            {
            }
            column(EmployeeName; EmployeeName)
            {
            }
            column(AppraisalPeriod; AppraisalPeriod)
            {
            }
            column(Division; Division)
            {
            }
            column(Department; Department)
            {
            }

            trigger OnAfterGetRecord()
            begin
                EmployeeName := '';
                AppraisalPeriod := '';
                Division := '';
                Department := '';
                if not AppraisalHeader.Get("Weakness Development Plan"."Appraisal No.", "Weakness Development Plan"."Employee No.") then
                    CurrReport.Skip;
                EmployeeName := AppraisalHeader."Employee Name";
                AppraisalPeriod := AppraisalHeader."Appraisal Period";
                Division := AppraisalHeader."Global Dimension 1 Code";
                Department := AppraisalHeader."Global Dimension 2 Code";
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
        EmployeeName: Text;
        AppraisalPeriod: Text;
        Division: Text;
        Department: Text;
        AppraisalHeader: Record "Appraisal Header";
}

