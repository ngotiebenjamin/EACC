report 52203488 "Get Detailed Variance"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    ProcessingOnly = true;

    dataset
    {
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(Regenerate; Regenerate)
                {
                    ApplicationArea = all;
                }
                field("Use Already Generated"; "Use Already Generated")
                {
                    ApplicationArea = all;
                }
                field("Report Nature"; ReportNature)
                {
                    ApplicationArea = all;
                }
                field("Previous Period"; PreviousPeriod)
                {
                    TableRelation = "Payroll Periods"."Start Date";
                    ApplicationArea = all;
                }
                field("Current Period"; CurrentPeriod)
                {
                    TableRelation = "Payroll Periods"."Start Date";
                    ApplicationArea = all;
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        if ReportNature in [ReportNature::" "] then
            Error('You have to select the nature of report');
        if ReportNature in [ReportNature::Detailed] then begin
            if Regenerate then begin
                DetailedPayrollVariance.Reset();
                DetailedPayrollVariance.SetRange(Nature, DetailedPayrollVariance.Nature::Detailed);
                DetailedPayrollVariance.DeleteAll;
                CalculateVariance.IanCalculateVariance(PreviousPeriod, CurrentPeriod);
                Commit;
                DetailedPayrollVariance.Reset();
                if DetailedPayrollVariance.FindFirst() then
                    REPORT.Run(Report::"Detailed Payroll Variance", true, false, DetailedPayrollVariance)
                else
                    Message('No Variance found');
            end;

            if "Use Already Generated" then begin
                DetailedPayrollVariance.Reset();
                if DetailedPayrollVariance.FindFirst() then
                    REPORT.Run(Report::"Detailed Payroll Variance", true, false, DetailedPayrollVariance)
                else
                    Message('No Variance found');
            end;
        end;

        if ReportNature in [ReportNature::"Leavers&Joiners"] then begin
            if Regenerate then begin
                DetailedPayrollVariance.Reset();
                DetailedPayrollVariance.SetRange(Nature, DetailedPayrollVariance.Nature::Existence);
                DetailedPayrollVariance.DeleteAll;
                CalculateVariance.IanGetLeaversAndJoimers(PreviousPeriod, CurrentPeriod);
                Commit;
                DetailedPayrollVariance.Reset();
                DetailedPayrollVariance.SetRange(Nature, DetailedPayrollVariance.Nature::Existence);
                if DetailedPayrollVariance.FindFirst() then
                    REPORT.Run(Report::"Payroll Leavers And Joiners", true, false, DetailedPayrollVariance)
                else
                    Message('No Variance found');
            end;

            if "Use Already Generated" then begin
                DetailedPayrollVariance.Reset();
                DetailedPayrollVariance.SetRange(Nature, DetailedPayrollVariance.Nature::Existence);
                if DetailedPayrollVariance.FindFirst() then
                    REPORT.Run(Report::"Payroll Leavers And Joiners", true, false, DetailedPayrollVariance)
                else
                    Message('No Variance found');
            end;
        end;
    end;

    var
        CalculateVariance: Codeunit "Calculate Variance";
        PreviousPeriod: Date;
        CurrentPeriod: Date;
        DetailedPayrollVariance: Record "Detailed Payroll Variance";
        Regenerate: Boolean;
        "Use Already Generated": Boolean;
        ReportNature: Option " ",Detailed,"Leavers&Joiners";
}

