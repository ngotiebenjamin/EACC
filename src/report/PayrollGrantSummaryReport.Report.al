report 52203548 "Payroll Grant Summary Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Payroll Grant Summary Report.rdl';

    dataset
    {
        dataitem("Payroll Charged Grants"; "Payroll Charged Grants")
        {
            RequestFilterFields = "Payroll Period", "Emp Code", "Payroll Type";
            column(EmpCode_PayrollChargedGrants; "Payroll Charged Grants"."Emp Code")
            {
            }
            column(PayrollPeriod_PayrollChargedGrants; "Payroll Charged Grants"."Payroll Period")
            {
            }
            column(PeriodMonth_PayrollChargedGrants; "Payroll Charged Grants"."Period Month")
            {
            }
            column(PeriodYear_PayrollChargedGrants; "Payroll Charged Grants"."Period Year")
            {
            }
            column(GrantCode_PayrollChargedGrants; "Payroll Charged Grants"."Grant Code")
            {
            }
            column(Percentage_PayrollChargedGrants; "Payroll Charged Grants".Percentage)
            {
            }
            column(MonthName; MonthName)
            {
            }
            column(USERID; UserId)
            {
            }
            column(TODAY; Today)
            {
            }
            column(NationalID; NationalID)
            {
            }
            column(Title; Title)
            {
            }
            column(PeriodName; PeriodName)
            {
            }
            column(CurrReport_PAGENO; 100)
            {
            }
            column(companyinfo_Picture; companyinfo.Picture)
            {
            }
            column(companyinfoName; companyinfo.Name)
            {
            }
            column(BasicPay; BasicPay)
            {
            }
            column(GrossPay; GrossPay)
            {
            }
            column(EmployeeName; EmployeeName)
            {
            }
            column(NetPay; NetPay)
            {
            }
            column(TotNetPay; TotNetPay)
            {
            }
            column(TotGrossPay; TotGrossPay)
            {
            }
            column(TotBasicPay; TotBasicPay)
            {
            }
            column(SHIF; SHIF)
            {
            }
            column(PAYE; PAYE)
            {
            }
            column(NSSF; NSSF)
            {
            }
            column(Pension; Pension)
            {
            }
            column(OtherDeduction; OtherDeduction)
            {
            }
            column(OtherAllowances; OtherAllowances)
            {
            }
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
            dataitem(Employee; Employee)
            {
                DataItemLink = "No." = FIELD("Emp Code");
                RequestFilterFields = "Global Dimension 6 Code";
                column(AppliedFilters; AppliedFilters)
                {
                }

                trigger OnPreDataItem()
                begin
                    AppliedFilters := Employee.GetFilters;
                    if AppliedFilters = '' then
                        AppliedFilters := 'None';
                end;
            }

            trigger OnAfterGetRecord()
            begin
                objEmp.Get("Payroll Charged Grants"."Emp Code");
                EmployeeName := objEmp."Full Name";
                BasicPay := 0;
                GrossPay := 0;
                NetPay := 0;
                Pension := 0;
                SHIF := 0;
                NSSF := 0;
                PAYE := 0;
                OtherDeduction := 0;
                OtherAllowances := 0;

                /*IF "Payroll Charged Grants"."Period Month" IN [1] THEN
                  MonthName:='Jan';
                
                IF "Payroll Charged Grants"."Period Month" IN [2] THEN
                  MonthName:='Feb';
                
                IF "Payroll Charged Grants"."Period Month" IN [3] THEN
                  MonthName:='March';
                
                IF "Payroll Charged Grants"."Period Month" IN [4] THEN
                  MonthName:='April';
                
                IF "Payroll Charged Grants"."Period Month" IN [5] THEN
                  MonthName:='May';
                
                IF "Payroll Charged Grants"."Period Month" IN [6] THEN
                  MonthName:='June';
                
                IF "Payroll Charged Grants"."Period Month" IN [7] THEN
                  MonthName:='July';
                
                IF "Payroll Charged Grants"."Period Month" IN [8] THEN
                  MonthName:='Aug';
                
                IF "Payroll Charged Grants"."Period Month" IN [9] THEN
                  MonthName:='Sep';
                
                IF "Payroll Charged Grants"."Period Month" IN [10] THEN
                  MonthName:='Oct';
                
                IF "Payroll Charged Grants"."Period Month" IN [11] THEN
                  MonthName:='Nov';
                
                IF "Payroll Charged Grants"."Period Month" IN [12] THEN
                  MonthName:='Dec';
                */

                PeriodTrans.Reset();
                PeriodTrans.SetRange(PeriodTrans."Employee Code", "Payroll Charged Grants"."Emp Code");
                PeriodTrans.SetRange(PeriodTrans."Payroll Period", "Payroll Charged Grants"."Payroll Period");
                PeriodTrans.SetFilter(PeriodTrans."Transaction Code", '=%1|=%2|=%3', 'BPAY', 'GPAY', 'NPAY');
                PeriodTrans.SetCurrentKey(PeriodTrans."Employee Code", PeriodTrans."Period Month", PeriodTrans."Period Year",
                PeriodTrans."Group Order", PeriodTrans."Sub Group Order");
                if PeriodTrans.Find('-') then
                    repeat
                        if PeriodTrans."Transaction Code" = 'BPAY' then begin
                            BasicPay := (PeriodTrans.Amount * ("Payroll Charged Grants".Percentage / 100));
                        end;

                        if PeriodTrans."Transaction Code" = 'GPAY' then begin
                            GrossPay := (PeriodTrans.Amount * ("Payroll Charged Grants".Percentage / 100));
                        end;

                        if PeriodTrans."Transaction Code" = 'NPAY' then begin
                            NetPay := (PeriodTrans.Amount * ("Payroll Charged Grants".Percentage / 100));
                        end;

                    until PeriodTrans.Next = 0;

                PeriodTrans.Reset();
                PeriodTrans.SetRange(PeriodTrans."Employee Code", "Payroll Charged Grants"."Emp Code");
                PeriodTrans.SetRange(PeriodTrans."Payroll Period", "Payroll Charged Grants"."Payroll Period");
                PeriodTrans.SetFilter("Group Text", 'ALLOWANCE');
                if PeriodTrans.Find('-') then begin
                    repeat
                        OtherAllowances += (PeriodTrans.Amount * ("Payroll Charged Grants".Percentage / 100));
                    until PeriodTrans.Next = 0;
                end;

                PeriodTrans.Reset();
                PeriodTrans.SetRange(PeriodTrans."Employee Code", "Payroll Charged Grants"."Emp Code");
                PeriodTrans.SetRange(PeriodTrans."Payroll Period", "Payroll Charged Grants"."Payroll Period");
                PeriodTrans.SetRange("Group Text", 'DEDUCTIONS');
                PeriodTrans.SetFilter("Transaction Code", '<>%1|<>%2', 'TOT-DED', 'NSSFVC01');
                if PeriodTrans.Find('-') then begin
                    repeat
                        OtherDeduction += (PeriodTrans.Amount * ("Payroll Charged Grants".Percentage / 100));
                    until PeriodTrans.Next = 0;
                end;

                PeriodTrans.Reset();
                PeriodTrans.SetRange(PeriodTrans."Employee Code", "Payroll Charged Grants"."Emp Code");
                PeriodTrans.SetRange(PeriodTrans."Payroll Period", "Payroll Charged Grants"."Payroll Period");
                PeriodTrans.SetFilter("Transaction Code", '%1|%2', 'NSSF', 'NSSFVC01');
                if PeriodTrans.Find('-') then begin
                    repeat
                        NSSF += (PeriodTrans.Amount * ("Payroll Charged Grants".Percentage / 100));
                    until PeriodTrans.Next = 0;
                end;


                PeriodTrans.Reset();
                PeriodTrans.SetRange(PeriodTrans."Employee Code", "Payroll Charged Grants"."Emp Code");
                PeriodTrans.SetRange(PeriodTrans."Payroll Period", "Payroll Charged Grants"."Payroll Period");
                PeriodTrans.SetFilter("Transaction Code", 'PAYE');
                if PeriodTrans.Find('-') then begin
                    repeat
                        PAYE += (PeriodTrans.Amount * ("Payroll Charged Grants".Percentage / 100));
                    until PeriodTrans.Next = 0;
                end;


                PeriodTrans.Reset();
                PeriodTrans.SetRange(PeriodTrans."Employee Code", "Payroll Charged Grants"."Emp Code");
                PeriodTrans.SetRange(PeriodTrans."Payroll Period", "Payroll Charged Grants"."Payroll Period");
                PeriodTrans.SetFilter("Transaction Code", 'SHIF');
                if PeriodTrans.Find('-') then begin
                    repeat
                        SHIF += (PeriodTrans.Amount * ("Payroll Charged Grants".Percentage / 100));
                    until PeriodTrans.Next = 0;
                end;


                PeriodTrans.Reset();
                PeriodTrans.SetRange(PeriodTrans."Employee Code", "Payroll Charged Grants"."Emp Code");
                PeriodTrans.SetRange(PeriodTrans."Payroll Period", "Payroll Charged Grants"."Payroll Period");
                PeriodTrans.SetFilter("Transaction Code", 'PENSION');
                if PeriodTrans.Find('-') then begin
                    repeat
                        Pension += (PeriodTrans.Amount * ("Payroll Charged Grants".Percentage / 100));
                    until PeriodTrans.Next = 0;
                end;



                if GrossPay <= 0 then
                    CurrReport.Skip;
                TotBasicPay := TotBasicPay + BasicPay;
                TotGrossPay := TotGrossPay + GrossPay;
                TotNetPay := TotNetPay + NetPay;
                OtherDeduction := OtherDeduction - Pension;

                Title := '';
                NationalID := '';

                objEmp.Get("Payroll Charged Grants"."Emp Code");

                Title := objEmp."Job Description";
                NationalID := objEmp."National ID";

                if TotGrossPay = 0 then
                    CurrReport.Skip;

            end;

            trigger OnPreDataItem()
            begin
                if "Payroll Charged Grants".GetFilter("Payroll Period") = '' then
                    Error('You have to select the period');
                AppliedFilters := Employee.GetFilters;
                if AppliedFilters = '' then
                    AppliedFilters := 'None';
            end;

            trigger OnPostDataItem()
            begin

                ApprovalEntry.Reset();
                ApprovalEntry.SetRange("Table ID", 58003);
                ApprovalEntry.SetRange("Document No.", format("Payroll Charged Grants"."Payroll Period"));
                if ApprovalEntry.FindFirst() then begin
                    SenderID := ApprovalEntry."Sender ID";
                    DateTimeSend := Format(ApprovalEntry."Date-Time Sent for Approval");
                    if UserSetup.Get(SenderID) then begin
                        UserSetup.CalcFields("User Signature");
                    end;
                end;

                ApprovalEntry.Reset();
                ApprovalEntry.SetRange("Table ID", 58003);
                ApprovalEntry.SetRange("Document No.", format("Payroll Charged Grants"."Payroll Period"));
                ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                ApprovalEntry.SetRange("Sequence No.", 1);
                if ApprovalEntry.FindSet then begin
                    FirstApproverID := ApprovalEntry."Approver ID";
                    DateTimeFirstApprove := Format(ApprovalEntry."Last Date-Time Modified");
                    if UserSetup1.Get(FirstApproverID) then begin
                        UserSetup1.CalcFields("User Signature");
                    end;

                    ApprovalEntry.Reset();
                    ApprovalEntry.SetRange("Table ID", 58003);
                    ApprovalEntry.SetRange("Document No.", format("Payroll Charged Grants"."Payroll Period"));
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                    ApprovalEntry.SetRange("Sequence No.", 2);
                    if ApprovalEntry.FindFirst() then begin
                        SecondApproverID := ApprovalEntry."Approver ID";
                        DateTimeSecondApprove := Format(ApprovalEntry."Last Date-Time Modified");
                        if UserSetup2.Get(SecondApproverID) then begin
                            UserSetup2.CalcFields("User Signature");
                        end;
                    end;

                    ApprovalEntry.Reset();
                    ApprovalEntry.SetRange("Table ID", 58003);
                    ApprovalEntry.SetRange("Document No.", format("Payroll Charged Grants"."Payroll Period"));
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                    ApprovalEntry.SetRange("Sequence No.", 3);
                    if ApprovalEntry.FindFirst() then begin
                        ThirdApproverID := ApprovalEntry."Approver ID";
                        DateTimeThirdApprove := Format(ApprovalEntry."Last Date-Time Modified");
                        if UserSetup3.Get(ThirdApproverID) then begin
                            UserSetup3.CalcFields("User Signature");
                        end;
                    end;

                    ApprovalEntry.Reset();
                    ApprovalEntry.SetRange("Table ID", 58003);
                    ApprovalEntry.SetRange("Document No.", format("Payroll Charged Grants"."Payroll Period"));
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                    ApprovalEntry.SetRange("Sequence No.", 4);
                    if ApprovalEntry.FindFirst() then begin
                        FourthApproverID := ApprovalEntry."Approver ID";
                        DateTimeFourthApprove := Format(ApprovalEntry."Last Date-Time Modified");
                        if UserSetup4.Get(FourthApproverID) then begin
                            UserSetup4.CalcFields("User Signature");
                        end;
                    end;
                    ApprovalEntry.Reset();
                    ApprovalEntry.SetRange("Table ID", 58003);
                    ApprovalEntry.SetRange("Document No.", format("Payroll Charged Grants"."Payroll Period"));
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                    ApprovalEntry.SetRange("Sequence No.", 5);
                    if ApprovalEntry.FindFirst() then begin
                        FifthApproverID := ApprovalEntry."Approver ID";
                        DateTimeFifthApprove := Format(ApprovalEntry."Last Date-Time Modified");
                        if UserSetup5.Get(FifthApproverID) then begin
                            UserSetup5.CalcFields("User Signature");
                        end;
                    end;
                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
            }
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

        objPeriod.Reset();
        objPeriod.SetRange(objPeriod."Start Date", "Payroll Charged Grants"."Payroll Period");
        if objPeriod.Find('-') then begin
            PeriodName := objPeriod."Period Name";
        end;

        if CompanyInformation.Get() then
            CompanyInformation.CalcFields(CompanyInformation.Picture);
    end;

    var
        PeriodTrans: Record "Payroll Period Transaction";
        BasicPay: Decimal;
        GrossPay: Decimal;
        NetPay: Decimal;
        TotBasicPay: Decimal;
        TotGrossPay: Decimal;
        TotNetPay: Decimal;
        EmployeeName: Text[150];
        objEmp: Record Employee;
        objPeriod: Record "Payroll Periods";
        SelectedPeriod: Date;
        PeriodName: Text[30];
        PeriodFilter: Text[30];
        companyinfo: Record "Company Information";
        Gross_and_Net_pay_scheduleCaptionLbl: Label 'Gross and Net pay schedule';
        Basic_Pay_CaptionLbl: Label 'Basic Pay:';
        Gross_Pay_CaptionLbl: Label 'Gross Pay:';
        Net_Pay_CaptionLbl: Label 'Net Pay:';
        User_Name_CaptionLbl: Label 'User Name:';
        Print_Date_CaptionLbl: Label 'Print Date:';
        Period_CaptionLbl: Label 'Period:';
        Page_No_CaptionLbl: Label 'Page No:';
        Prepared_by_______________________________________Date_________________CaptionLbl: Label 'Prepared by……………………………………………………..                 Date……………………………………………';
        Checked_by________________________________________Date_________________CaptionLbl: Label 'Checked by…………………………………………………..                   Date……………………………………………';
        Authorized_by____________________________________Date_________________CaptionLbl: Label 'Authorized by……………………………………………………..              Date……………………………………………';
        Approved_by______________________________________Date_________________CaptionLbl: Label 'Approved by……………………………………………………..                Date……………………………………………';
        Totals_CaptionLbl: Label 'Totals:';
        Percentage: Decimal;
        SHIF: Decimal;
        PAYE: Decimal;
        NSSF: Decimal;
        Pension: Decimal;
        OtherDeduction: Decimal;
        OtherAllowances: Decimal;
        PensionCode: Code[50];
        IncludeInactiveEmployees: Boolean;
        CompanyInformation: Record "Company Information";
        NationalID: Code[10];
        Title: Text;
        AppliedFilters: Text;
        MonthName: Text;

        ApprovalEntry: Record "Approval Entry";
        SenderID: Code[80];
        DateTimeSend: Text;
        SenderSignature: Variant;
        FirstApproverID: Code[80];
        DateTimeFirstApprove: Text;
        FirstApproveSignature: Variant;
        SecondApproverID: Code[80];
        DateTimeSecondApprove: Text;
        SecondApproveSignature: Variant;
        ThirdApproverID: Code[80];
        DateTimeThirdApprove: Text;
        ThirdApproveSignature: Variant;
        FourthApproverID: Code[80];
        DateTimeFourthApprove: Text;
        FourthApproveSignature: Variant;
        FifthApproverID: Code[80];
        DateTimeFifthApprove: Text;
        FifthApproveSignature: Variant;
        UserSetup1: Record "User Setup";
        UserSetup2: Record "User Setup";
        UserSetup3: Record "User Setup";
        UserSetup4: Record "User Setup";
        UserSetup5: Record "User Setup";
        UserSetup6: Record "User Setup";

        UserSetup: record "User Setup";
}

