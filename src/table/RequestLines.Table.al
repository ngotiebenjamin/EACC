table 52203679 "Request Lines"
{

    fields
    {
        field(1; "Request No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Account No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "G/L Account"."No." WHERE("Account Type" = CONST(Posting),
                                                       "Direct Posting" = CONST(true));

            trigger OnValidate()
            begin
                if ("Account No" <> '') and (Rec.IsEmpty) then
                    Rec.Insert;
                if (xRec."Account No" <> Rec."Account No") then begin
                    "Account Name" := '';
                    Unbudgeted := false;
                    //Description:='';
                    Amount := 0;
                    "Amount (LCY)" := 0;
                    "Available Amount" := 0;
                    "Budgeted Amount" := 0;
                    "Total Expenditure" := 0;
                    "Commited Amount" := 0;
                end;

                if GLAccount.Get("Account No") then begin
                    "Account Name" := GLAccount.Name;
                    Validate("Budget G/L Account", "Account No");
                end;
                if RequestHeader.Get("Request No") then begin
                    "Budget Code" := RequestHeader."Budget Code";

                    "Available Amount" := "Budgeted Amount" - ("Total Expenditure" + "Commited Amount");
                    //Calculate the Other Lines Amount.
                    AmountFromPreviousLines := 0;
                    RequestLines.Reset();
                    RequestLines.SetRange("Request No", "Request No");
                    RequestLines.SetRange("Account No", "Account No");
                    RequestLines.SetFilter("Line No", '<>%1', "Line No");
                    if RequestLines.FindSet then begin
                        RequestLines.CalcSums("Amount (LCY)");
                        AmountFromPreviousLines := RequestLines."Amount (LCY)";
                        //MESSAGE('%1',AmountFromPreviousLines);

                    end;
                    "Balance Before Entry" := "Budgeted Amount" - ("Total Expenditure" + AmountFromPreviousLines);
                    //MESSAGE('%1,%2,%3,%4,%5',"Budget G/L Account","Budgeted Amount","Total Expenditure",AmountFromPreviousLines,"Balance Before Entry");

                    if "Available Amount" < 0 then
                        "Available Amount" := 0;
                end else begin
                    "Account Name" := '';
                    Unbudgeted := false;
                    //Description:='';
                    Amount := 0;
                    "Amount (LCY)" := 0;
                    "Available Amount" := 0;
                    "Budgeted Amount" := 0;
                    "Total Expenditure" := 0;
                    "Commited Amount" := 0;
                end;
                AmountFromPreviousLines := 0;
                RequestLines.Reset();
                RequestLines.SetRange("Request No", "Request No");
                RequestLines.SetRange("Account No", "Budget G/L Account");
                RequestLines.SetFilter("Line No", '<>%1', "Line No");
                if RequestLines.FindFirst() then begin
                    RequestLines.CalcSums("Amount (LCY)");
                    AmountFromPreviousLines := RequestLines."Amount (LCY)";
                end;

            end;
        }
        field(3; "Account Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; Description; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(5; Amount; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin

                if Surrender then
                    if Amount > "Imprest Amount" then
                        Error('Amount cannot be higher than %1', "Imprest Amount");

                if not Surrender then begin

                    if GLAccount.Get("Account No") then begin
                        "Account Name" := GLAccount.Name;
                        if RequestHeader.Get("Request No") then begin
                            if RequestHeader."Request Type" <> RequestHeader."Request Type"::Surrender then
                                RequestHeader.TestField("Global Dimension 1 Code");
                            RequestHeader.TestField("Budget Code");
                            "Budget Code" := RequestHeader."Budget Code";
                        end;
                        "Account Name" := GLAccount.Name;
                        AmountFromPreviousLines := 0;

                        if "Available Amount" < 0 then
                            "Available Amount" := 0;
                    end;

                end;

                if RequestHeader.Get("Request No") then begin
                    if RequestHeader."Currency Code" = '' then
                        "Amount (LCY)" := Amount;
                    if RequestHeader."Currency Code" <> '' then
                        "Amount (LCY)" := Amount * RequestHeader."Exchange Rate";
                end;

                Validate("Amount (LCY)");
                "Balance Less Entry" := "Balance Before Entry" - "Amount (LCY)";
            end;
        }
        field(6; "Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin

                if not Surrender then begin
                    if "Amount (LCY)" > "Available Amount" then begin
                        Unbudgeted := true;
                        Message('Amount exceeds the budget by %1', Abs("Balance Less Entry"));
                    end;
                end;

                if "PD Transaction Code" <> '' then begin
                    if not Taxable then begin
                        "Net Allowance Amount" := "Amount (LCY)";
                        "Taxable Amount" := 0;
                    end;
                end;
            end;
        }
        field(7; "Exchange Rate"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(8; Surrender; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Line No"; Integer)
        {
            AutoIncrement = false;
            DataClassification = CustomerContent;
        }
        field(10; "Budget Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Available Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(12; "Budgeted Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(13; "Commited Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(14; "Total Expenditure"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(15; Unbudgeted; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(16; "From Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(17; "To Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(18; "Imprest Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(19; "From Imprest"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(20; "Transaction Type"; Code[20])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
            end;
        }
        field(21; "Tax Code"; Code[30])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Tax Code" <> '' then
                    TestField(Taxable, true);
                "Tax Amount" := Round(("Taxable Amount" * ("Tax Percentage" / 100)), 0.01, '=');
                "Net Allowance Amount" := "Amount (LCY)" - "Tax Amount";
            end;
        }
        field(22; "Tax Percentage"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(23; "Net Allowance Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(24; "Tax Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(25; "Employee No"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("Employee No") then begin
                    "Employee Name" := Employee."Full Name";
                    //Employee.TESTFIELD(Grade);
                    "Payroll Scale" := Employee.Grade;
                    "Board Member" := Employee."Nature Of Employment";
                end else
                    "Employee Name" := '';
            end;
        }
        field(26; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(27; "PD Transaction Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(28; Taxable; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(29; "Taxable Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(30; "Payroll Scale"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(31; "Tax Relief"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(32; "No of Children"; Integer)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin

                Validate(Amount, ("No of Children" * "Child Rate"));
                Validate("Tax Relief", ("Daily Tax Relief" * "No of Children"));
                Validate("Taxable Amount", (Amount - "Tax Relief"));
                Validate("Tax Code");
                Validate(Amount);
            end;
        }
        field(33; "Child Rate"; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                Validate("No of Children");
            end;
        }
        field(34; "Relief Days"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(35; "Daily Tax Relief"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(36; "CBS Processed"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(37; "CBS Member Id"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(38; "Board Member"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Contract,Permanent,Board';
            OptionMembers = " ",Contract,Permanent,Board;
        }
        field(39; "Allow Edit"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(40; "Balance Less Entry"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;

            trigger OnValidate()
            begin
                PurchSetup.Get;
                BudgetDep := 0;
                HalfDep := 0;
                AlmDEp := 0;
                Bless := 0;
                BudgetDep := "Budgeted Amount" - "Balance Less Entry";
                Bless := "Balance Before Entry" - "Amount (LCY)";
                if Bless < HalfDep then begin
                    "Budget Depletion" := "Budget Depletion"::"75";
                    // MESSAGE('%1 %2',Bless,HalfDep);
                end;
                if Bless < AlmDEp then begin
                    "Budget Depletion" := "Budget Depletion"::"90";
                    //MESSAGE('%1 %2',Bless,AlmDEp);
                end;
                if Unbudgeted = true then begin
                    "Budget Depletion" := "Budget Depletion"::"100";
                end;
            end;
        }
        field(41; "Budget Depletion"; Option)
        {
            DataClassification = CustomerContent;
            Editable = false;
            OptionCaption = ' ,75,90,100';
            OptionMembers = " ","75","90","100";
        }
        field(42; "Balance Before Entry"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;

            trigger OnValidate()
            begin
                PurchSetup.Get;
                BudgetDep := 0;
                HalfDep := 0;
                AlmDEp := 0;
                Bless := 0;
                BudgetDep := "Budgeted Amount" - "Balance Less Entry";
                Bless := "Balance Before Entry" - Amount;
                if "Balance Less Entry" < HalfDep then begin
                    "Budget Depletion" := "Budget Depletion"::"75";
                    //MESSAGE('%1 %2',"Balance Less Entry",HalfDep);
                end;
                if "Balance Less Entry" < AlmDEp then begin
                    "Budget Depletion" := "Budget Depletion"::"90";
                    //MESSAGE('%1 %2',"Balance Less Entry",AlmDEp);
                end;
                if Unbudgeted = true then begin
                    "Budget Depletion" := "Budget Depletion"::"100";
                end;
                if ("Balance Less Entry" > HalfDep) or ("Balance Less Entry" > AlmDEp) then
                    "Budget Depletion" := "Budget Depletion"::" ";
            end;
        }
        field(43; "Budget G/L Account"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "G/L Account"."No.";

            trigger OnValidate()
            begin

            end;
        }
        field(44; Additional; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Request No", "Employee No", "PD Transaction Code", "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if RequestHeader.Get("Request No") then
            if RequestHeader.Status <> RequestHeader.Status::New then
                Error('You can only delete Lines for an Open Imprest');
    end;

    trigger OnInsert()
    begin
        if RequestHeader.Get("Request No") then begin
            RequestHeader.TestField("Global Dimension 1 Code");
            RequestHeader.TestField("Budget Code");
            "Budget Code" := RequestHeader."Budget Code";
            Description := RequestHeader.Purpose;
        end;
    end;

    trigger OnModify()
    begin
        if "PD Transaction Code" <> '' then
            Validate("Account No");
    end;

    var
        GLAccount: Record "G/L Account";
        RequestHeader: Record "Request Header";
        IanSoftFactory: Codeunit IanSoftFactory;
        AmountFromPreviousLines: Decimal;
        Employee: Record Employee;
        PerDiemRates: Record "Per Diem Rates";
        PerDiemScalesPage: Page "Per Diem Scales LookUp";
        PurchSetup: Record "Purchases & Payables Setup";
        LinesAmounts: Decimal;
        BudgetDep: Decimal;
        HalfDep: Decimal;
        AlmDEp: Decimal;
        Bless: Decimal;
        RequestLines: Record "Request Lines";

    local procedure IanGetAmountFromPreviousLines(AccountNo: Code[20]; ReqNo: Code[20]; LineN: Integer): Decimal
    var
        RequestLines: Record "Request Lines";
    begin
        RequestLines.Reset();
        RequestLines.SetRange("Request No", ReqNo);
        RequestLines.SetRange("Account No", AccountNo);
        RequestLines.SetFilter("Line No", '<>%1', LineN);
        if RequestLines.FindSet then begin
            RequestLines.CalcSums("Amount (LCY)");
            exit(RequestLines."Amount (LCY)");
        end;
    end;
}

