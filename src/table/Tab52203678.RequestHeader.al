table 52203678 "Request Header"
{
    DrillDownPageId = "Salary Advance List";
    LookupPageId = "Salary Advance List";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin

                if Employee.Get("Employee No.") then begin
                    if "Request Type" = "Request Type"::"Salary Advance" then begin
                        //        IF IanCheckIfEmployeeHasOutstandingSalaryAdavance("Employee No.") THEN
                        //          ERROR('you have an outstanding salary advance');
                        IsOnLongTermContract("Employee No.");
                    end;
                    "Employee Name" := Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name";
                    "Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
                    "Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
                    if "Request Type" in ["Request Type"::Imprest, "Request Type"::"Staff_Board Allowance", "Request Type"::Surrender] then begin
                        "Employee Name" := Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name";
                    end;
                end;


                if "Request Type" in ["Request Type"::"Salary Advance"] then begin
                    HumanResourcesSetup.Get;

                    RequestHeader.Reset();
                    RequestHeader.SetRange("Request Type", RequestHeader."Request Type"::"Salary Advance");
                    RequestHeader.SetFilter(Status, '=%1', RequestHeader.Status::Approved);
                    RequestHeader.SetRange("Employee No.", Rec."Employee No.");
                    RequestHeader.SetRange("Year of Application", Date2DMY(Today, 3));
                    AppliedRequisitions := RequestHeader.Count;

                    if AppliedRequisitions >= HumanResourcesSetup."Maximum S Advance Applications" then
                        Error('You have already exhausted your applications for this year');

                    if PayrollSalaryCard.Get("Employee No.") then
                        "Basic Pay" := PayrollSalaryCard."Basic Pay";
                    if "Basic Pay" > 0 then
                        "1/3 of Basic" := 1 / 3 * "Basic Pay";
                end;


                // PayrollPeriods.Reset();
                // PayrollPeriods.SETRANGE(Closed,TRUE);
                // PayrollPeriods.SETCURRENTKEY("Start Date");
                // PayrollPeriods.SETASCENDING("Start Date",TRUE);
                // IF PayrollPeriods.FINDLAST THEN
                //  BEGIN
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Rec."Employee No.");
                PayrollPeriodTransaction.SetCurrentKey("Payroll Period");
                PayrollPeriodTransaction.SetRange("Transaction Code", 'NPAY');
                PayrollPeriodTransaction.SetAscending("Payroll Period", true);
                if PayrollPeriodTransaction.FindLast then begin
                    "Current Net Pay" := PayrollPeriodTransaction.Amount;
                    "Take Home" := PayrollPeriodTransaction.Amount
                end;
                // END;
                "Current Net Pay" := 30000;
            end;
        }
        field(3; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Request For"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Self,Other';
            OptionMembers = Self,Other;
        }
        field(5; "Request Type"; Enum "Request Type")
        {
            DataClassification = CustomerContent;
            // OptionCaption = ' ,Imprest,Surrender,Claim,Petty Cash,Commissioner & Short Term Staff Pay,Re-imbursement,Salary Advance,Car Loan,Mortgage';
            // OptionMembers = " ",Imprest,Surrender,Claim,"Petty Cash","Staff_Board Allowance","Re-imbursement","Salary Advance","Car Loan",Mortgage;

            trigger OnValidate()
            begin
                if "Request Type" <> "Request Type"::" " then
                    "Account Type" := "Account Type"::"Bank Account";
            end;
        }
        field(6; Purpose; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Paying Bank"; Code[30])
        {
            DataClassification = CustomerContent;
            Description = '// Changed to gl account for imprest';
            TableRelation = IF ("Account Type" = CONST("G/L Account")) "G/L Account"."No." WHERE("Account Type" = CONST(Posting))
            ELSE
            IF ("Account Type" = CONST("Bank Account")) "Bank Account"."No." WHERE("Currency Code" = FIELD("Currency Code"));

            trigger OnValidate()
            begin
                if BankAccount.Get("Paying Bank") then begin
                    "Paying Bank Name" := BankAccount.Name;

                    BankAccount.CalcFields("Balance (LCY)");
                    "Bank Balance" := BankAccount."Balance (LCY)";
                end else begin
                    "Paying Bank Name" := '';
                end;

                if GLAccount.Get("Paying Bank") then begin
                    "Paying Bank Name" := GLAccount.Name;
                end;

            end;
        }
        field(8; "Paying Bank Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(9; "Bank Balance"; Decimal)
        {
            Editable = false;
            FieldClass = Normal;
        }
        field(10; "Employee Balance"; Decimal)
        {
            CalcFormula = Sum("Detailed Employee Ledger Entry"."Amount (LCY)" WHERE("Employee No." = FIELD("Employee No.")));
            FieldClass = FlowField;
        }
        field(11; "Imprest Amount"; Decimal)
        {
            CalcFormula = Sum("Request Lines".Amount WHERE("Request No" = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(12; "Petty Cash Amount"; Decimal)
        {
            CalcFormula = Sum("Request Lines".Amount WHERE("Request No" = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(13; "Claim Amount"; Decimal)
        {
            CalcFormula = Sum("Request Lines".Amount WHERE("Request No" = FIELD("No."),
                                                            Surrender = CONST(false)));
            FieldClass = FlowField;
        }
        field(14; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(15; "No. Series"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(16; "Created On"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(17; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(18; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(19; Posted; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(20; "Posted By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(21; "Posted On"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(22; "Global Dimension 3 Code"; Code[40])
        {
            CaptionClass = '1,1,3';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3),
                                                          Blocked = CONST(false));
        }
        field(23; "Global Dimension 2 Code"; Code[40])
        {
            CaptionClass = '1,1,2';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2),
                                                          Blocked = CONST(false));

            trigger OnValidate()
            begin
            end;
        }
        field(24; "Surrender Amount"; Decimal)
        {
            CalcFormula = Sum("Request Lines".Amount WHERE("Request No" = FIELD("No."),
                                                            Surrender = CONST(true)));
            FieldClass = FlowField;
        }
        field(25; "Imprest No."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Request Header"."No." WHERE("Employee No." = FIELD("Employee No."),
                                                          Surrendered = CONST(false),
                                                          "Surrender Booked" = CONST(false),
                                                          "Request Type" = CONST(Imprest),
                                                          "Transfered To Payroll" = CONST(false),
                                                          Posted = CONST(true));

            trigger OnValidate()
            begin
                ///Unflag Imprest if the Imprest No. is changed.

                if xRec."Imprest No." <> Rec."Imprest No." then
                    if RequestHeader.Get(xRec."Imprest No.") then begin
                        RequestHeader."Surrender Booked" := false;
                        RequestHeader."Surrender No" := '';
                        RequestHeader.Modify(true);
                    end;
                ///
                if "Imprest No." <> '' then begin

                    if RequestHeader.Get(Rec."Imprest No.") then begin
                        RequestHeader."Surrender Booked" := true;
                        RequestHeader."Surrender No" := "No.";
                        RequestHeader.Modify(true);
                    end;

                    if RequestHeader.Get("Imprest No.") then begin
                        RequestHeader."Surrender Booked" := true;
                        RequestHeader."Surrender No" := "No.";
                        RequestHeader.Modify(true);
                        Rec.Purpose := RequestHeader.Purpose;
                        Rec."Global Dimension 1 Code" := RequestHeader."Global Dimension 1 Code";
                        Rec."Global Dimension 2 Code" := RequestHeader."Global Dimension 2 Code";
                        Rec."Currency Code" := RequestHeader."Currency Code";
                        Rec."Exchange Rate" := RequestHeader."Exchange Rate";
                        Rec."Exchange Rate Factor" := RequestHeader."Exchange Rate Factor";
                    end;

                    RequestLines.Reset();
                    RequestLines.SetRange("Request No", "No.");
                    if RequestLines.FindSet then
                        RequestLines.DeleteAll;



                    RequestLines.Reset();
                    RequestLines.SetRange("Request No", "Imprest No.");
                    if RequestLines.FindSet then begin
                        repeat
                            RequestLinesCopy.TransferFields(RequestLines);
                            RequestLinesCopy."Request No" := "No.";
                            RequestLinesCopy."Imprest Amount" := RequestLines.Amount;
                            RequestLinesCopy.Validate(Amount);
                            if "Currency Code" <> '' then
                                RequestLinesCopy."Amount (LCY)" := RequestLines.Amount * "Exchange Rate";
                            if "Currency Code" = '' then
                                RequestLinesCopy."Amount (LCY)" := RequestLines.Amount;

                            RequestLinesCopy.Surrender := true;
                            RequestLinesCopy."From Imprest" := true;
                            RequestLinesCopy.Insert;
                        until RequestLines.Next = 0;
                    end;
                end;
            end;
        }
        field(26; Surrendered; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(27; "Surrender Booked"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(28; "Surrender No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(29; "Expected Date of Surrender"; Date)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(30; "Pay Mode"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Payment Method".Code;
        }
        field(31; "Cheque No"; Code[15])
        {
            DataClassification = CustomerContent;
        }
        field(32; "EFT No"; Code[40])
        {
            DataClassification = CustomerContent;
        }
        field(33; "Currency Code"; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = Currency.Code;

            trigger OnValidate()
            begin
                CurrencyExchangeRate.Reset();
                CurrencyExchangeRate.SetRange("Currency Code", Rec."Currency Code");
                CurrencyExchangeRate.SetCurrentKey("Starting Date");
                if CurrencyExchangeRate.FindLast then
                    "Exchange Rate" := CurrencyExchangeRate."Relational Exch. Rate Amount";

                Validate("Exchange Rate");
            end;
        }
        field(34; "Exchange Rate"; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                "Exchange Rate Factor" := 1 / "Exchange Rate";
            end;
        }
        field(35; "Budget Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(36; "Exchange Rate Factor"; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                "Exchange Rate" := 1 / "Exchange Rate Factor";
            end;
        }
        field(37; "Requesting Employee"; Code[50])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Employee.Get("Requesting Employee") then begin
                    "Requesting Employee Name" := Employee."First Name" + '' + Employee."Middle Name" + '' + Employee."Last Name";
                end;
            end;
        }
        field(38; "Requesting Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(39; "Transfered To Payroll"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(40; "Date of Transfer"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(41; "Purpose Code"; Text[100])
        {
            DataClassification = CustomerContent;
            TableRelation = "Imprest Purpose"."Purpose Code";

            trigger OnValidate()
            var
                PayrollVitalSetup: Record "Payroll Vital Setup";
                NSSFICode: Code[20];
                NSSFIICode: Code[20];
            begin
                PayrollVitalSetup.Get;
                NSSFICode := PayrollVitalSetup."NSSF Tier I Code";
                NSSFIICode := PayrollVitalSetup."NSSF Tier II Code";
                if ImprestPurpose.Get("Purpose Code") then begin
                    Purpose := ImprestPurpose."Purpose Desscription";
                    if ImprestPurpose."New Employee" then begin
                        PayrollSalaryCard.Get("Employee No.");
                        "Basic Pay" := PayrollSalaryCard."Basic Pay";
                        "1/3 of Basic" := "Basic Pay" / 3;


                        "Take Home" := "Basic Pay" - (PayrollProcessing.fnGetEmployeePaye("Basic Pay", false) + PayrollProcessing.fnGetEmployeeSHIF("Basic Pay") + PayrollProcessing.GetBracketNSSFI(NSSFICode, "Basic Pay") + PayrollProcessing.GetBracketNSSFI(NSSFIICode, "Basic Pay"));
                        "Current Net Pay" := "Take Home";
                    end;
                    if not ImprestPurpose."New Employee" then begin
                        PayrollPeriodTransaction.Reset();
                        PayrollPeriodTransaction.SetRange("Employee Code", Rec."Employee No.");
                        PayrollPeriodTransaction.SetCurrentKey("Payroll Period");
                        PayrollPeriodTransaction.SetRange("Transaction Code", 'NPAY');
                        PayrollPeriodTransaction.SetAscending("Payroll Period", true);
                        if PayrollPeriodTransaction.FindLast then begin
                            "Current Net Pay" := PayrollPeriodTransaction.Amount;
                            "Take Home" := PayrollPeriodTransaction.Amount;
                        end;
                    end;
                end;
            end;
        }
        field(42; "To Recover From Payroll"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(43; "Receipt No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(44; "Receipt Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(45; "Actual Imprest Amount"; Decimal)
        {
            CalcFormula = Sum("Request Lines"."Imprest Amount" WHERE("Request No" = FIELD("No."),
                                                                      Surrender = CONST(true)));
            FieldClass = FlowField;
        }
        field(46; "Date Approved"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(47; "Global Dimension 1 Code"; Code[50])
        {
            CaptionClass = '1,1,1';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1),
                                                          Blocked = CONST(false));
        }
        field(48; "Payroll Period"; Date)
        {
            DataClassification = CustomerContent;
            TableRelation = "Payroll Periods"."Start Date";
        }
        field(49; "Gross Allowance"; Decimal)
        {
            CalcFormula = Sum("Request Lines".Amount WHERE("Request No" = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(50; "Net Allowance(LCY)"; Decimal)
        {
            CalcFormula = Sum("Request Lines"."Net Allowance Amount" WHERE("Request No" = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(51; "Total Tax"; Decimal)
        {
            CalcFormula = Sum("Request Lines"."Tax Amount" WHERE("Request No" = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(52; "Account Type"; Enum "Gen. Journal Account Type")
        {
            DataClassification = CustomerContent;
        }
        field(53; "CBS Member Id"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(54; "Approval Entries"; Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE("Document No." = FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(55; "Loan Type"; Code[20])
        {
            DataClassification = CustomerContent;
            InitValue = 'SADVANCE';
        }
        field(56; "Repayment Period"; DateFormula)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(57; Instalments; Decimal)
        {
            Caption = 'Instalments (Months)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(58; "Basic Pay"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(59; "1/3 of Basic"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(60; "Take Home"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(61; "Amount Requested"; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                PayrollVitalSetup: Record "Payroll Vital Setup";
                NSSFICode: Code[20];
                NSSFIICode: Code[20];
            begin
                PayrollVitalSetup.Get;
                NSSFICode := PayrollVitalSetup."NSSF Tier I Code";
                NSSFIICode := PayrollVitalSetup."NSSF Tier II Code";
                if "Amount Requested" = 0 then
                    exit;
                "Take Home" := "Current Net Pay" - "Amount Requested";
                Paye := PayrollProcessing.fnGetEmployeePaye("Basic Pay", false);
                NSSF := PayrollProcessing.GetBracketNSSFI(NSSFICode, "Basic Pay") + PayrollProcessing.GetBracketNSSFI(NSSFIICode, "Basic Pay");
                SHIF := PayrollProcessing.fnGetEmployeeSHIF("Basic Pay");
                if "Amount Requested" > "Basic Pay" then
                    Error('Cannot exceed %1', "Basic Pay");
                if ImprestPurpose.Get("Purpose Code") then begin
                    if not ImprestPurpose."New Employee" then begin
                        if "Take Home" < "1/3 of Basic" then
                            Error('Exceeds a 1/3 rule')
                        else
                            Instalments := "Amount Requested";
                    end;
                    if ImprestPurpose."New Employee" then begin
                        if ("Basic Pay" - (Paye + NSSF + SHIF)) < "Amount Requested" then
                            Error('Exceeds %1', ("Basic Pay" - (Paye + NSSF + SHIF)))
                        else begin
                            Instalments := "Amount Requested";
                            "Take Home" := ("Basic Pay" - (Paye + NSSF + SHIF)) - "Amount Requested";
                        end;
                    end;
                end;

                if Date2DMY(Today, 2) = 11 then begin
                    Instalments := "Amount Requested";
                end;

                if Date2DMY(Today, 2) = 12 then begin
                    Instalments := "Amount Requested";
                end;
            end;
        }
        field(62; "Months Paid"; DateFormula)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(63; "Current Net Pay"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(64; "Imprest Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Local,International';
            OptionMembers = " ","Local",International;

            trigger OnValidate()
            begin
                if Rec."Imprest Type" <> xRec."Imprest Type" then begin
                    RequestLines.Reset();
                    RequestLines.SetRange("Request No", "No.");
                    if RequestLines.FindFirst() then
                        RequestLines.DeleteAll;
                end;
            end;
        }
        field(65; "Amount(LCY)"; Decimal)
        {
            CalcFormula = Sum("Request Lines"."Amount (LCY)" WHERE("Request No" = FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(66; "Rejection Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(67; "Year of Application"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(68; "Last Approval Date"; DateTime)
        {
            CalcFormula = Max("Approval Entry"."Last Date-Time Modified" WHERE("Document No." = FIELD("No."),
                                                                                Status = CONST(Approved)));
            FieldClass = FlowField;
        }
        field(69; "Interest Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "Interest Rate" < 0 then
                    Error('Interest rate cannot be less than 0');
            end;
        }
        field(70; "Loan Product"; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Loan Product Type"."Code" where("Request Type" = FIELD("Request Type"),
                                                            "InActive" = CONST(true));
            Caption = 'Product';
            trigger OnValidate()
            var
                LoanProductType: Record "Loan Product Type";
            begin
                if LoanProductType.Get("Loan Product") then begin
                    LoanProductType.TestField("Interest Rate");
                    LoanProductType.TestField("Maximum Amount");
                    LoanProductType.TestField("Maximum Installments");
                    LoanProductType.TestField("Rate Type");
                    "Interest Rate" := LoanProductType."Interest Rate";
                    // "Repayment Period" := LoanProductType."Repayment Period";
                    //  "Repayment Start Date" := LoanProductType."Repayment Start Date";
                    "Rate Type" := LoanProductType."Rate Type";
                end;
            end;
        }
        field(71; "Repayment Start Date"; Date)
        {
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "Repayment Start Date" < Today then
                    Error('Repayment start date cannot be less than today');
            end;
        }
        field(72; "Rate Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Amortised,Straight Line,Reducing Balance';
            OptionMembers = Amortised,"Straight Line","Reducing Balance";
        }
        field(73; "AHL Amount"; Decimal)
        {
            CalcFormula = sum("Request Lines"."AHL Amount" where("Request No" = field("No.")));
            FieldClass = FlowField;
        }
        field(74; "Net Allowance"; Decimal)
        {
            CalcFormula = Sum("Request Lines"."Net Allowance Amount" WHERE("Request No" = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(75; "Attachment Document Type"; Enum "Attachment Document Type")
        {
        }
        field(76; "Payroll Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ","Commissioner Payroll","Data Clerks";
        }
        field(77; "MyField"; Blob)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        //ERROR('You can not Delete this Document');
    end;

    trigger OnInsert()
    var
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        if "No." = '' then begin
            Case "Request Type" of
                "Request Type"::"Salary Advance":
                    begin
                        HumanResourcesSetup.Get;
                        HumanResourcesSetup.TestField("Salary Advance Nos.");
                        "No." := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Salary Advance Nos.", Today, true);
                        "Year of Application" := Date2DMY(Today, 3);
                        Validate("Loan Type");
                        Rec."Attachment Document Type" := "Attachment Document Type"::"Salary Advance";
                    end;
                "Request Type"::Mortgage:
                    begin
                        HumanResourcesSetup.Get;
                        HumanResourcesSetup.TestField("Mortgage Application Nos");
                        "No." := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Mortgage Application Nos", Today, true);
                        Rec."Attachment Document Type" := "Attachment Document Type"::Mortgage;
                    end;
                "Request Type"::"Car Loan":
                    begin
                        HumanResourcesSetup.Get;
                        HumanResourcesSetup.TestField("Car Loan Nos");
                        "No." := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Car Loan Nos", Today, true);
                        Rec."Attachment Document Type" := "Attachment Document Type"::"Car Loan";
                    end;
                "Request Type"::"Staff_Board Allowance":
                    begin
                        HumanResourcesSetup.Get;
                        HumanResourcesSetup.TestField("Staff Board Allowance Nos");
                        "No." := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Staff Board Allowance Nos", Today, true);
                        Rec."Attachment Document Type" := "Attachment Document Type"::"Staff-Board Allowance";
                    end;
            end;

        end;



        // GeneralLedgerSetup.GET;
        // GeneralLedgerSetup.TESTFIELD("Current Budget");
        // GeneralLedgerSetup.TESTFIELD("Current Budget End Date");
        // GeneralLedgerSetup.TESTFIELD("Current Budget Start Date");
        // "Budget Code":=GeneralLedgerSetup."Current Budget";
        "Created By" := UserId;
        "Created On" := Today;

        if "Request For" in ["Request For"::Self] then begin
            if UserSetup.Get(UserId) then begin
                "Employee No." := UserSetup."Employee No.";
                Validate("Employee No.");
            end;
        end;

        if "Request For" in ["Request For"::Other] then begin
            if UserSetup.Get(UserId) then begin
                "Requesting Employee" := UserSetup."Employee No.";
                Validate("Requesting Employee");
            end;
        end;
    end;

    trigger OnModify()
    begin
        RequestLines.Reset();
        RequestLines.SetRange("Request No", "No.");
        if RequestLines.FindSet then
            repeat
                if "Currency Code" <> '' then
                    RequestLines."Amount (LCY)" := RequestLines.Amount * "Exchange Rate";
                RequestLines."Net Allowance Amount" := RequestLines."Amount (LCY)";
                if "Currency Code" = '' then
                    RequestLines."Amount (LCY)" := RequestLines.Amount;
                RequestLines."Net Allowance Amount" := RequestLines."Amount (LCY)";
                RequestLines.Modify;
            until RequestLines.Next = 0;
    end;

    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        NoSeriesManagement: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        Employee: Record Employee;
        RequestLines: Record "Request Lines";
        RequestLinesCopy: Record "Request Lines";
        RequestHeader: Record "Request Header";
        BankAccount: Record "Bank Account";
        GeneralLedgerSetup: Record "General Ledger Setup";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        ImprestPurpose: Record "Imprest Purpose";
        GLAccount: Record "G/L Account";
        StaffLoans: Record "Staff Loans";
        PayrollPeriods: Record "Payroll Periods";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollSalaryCard: Record "Payroll Salary Card";
        PVLine: Record "Request Lines";
        PVLines: Record "Request Lines";
        PaymentMethod: Record "Payment Method";
        PV: Record "Request Header";
        EmploymentContract: Record "Employment Contract";
        EmployeeContractDetails: Record "Employee Contract Details";
        HumanResourcesSetup: Record "Human Resources Setup";
        AppliedRequisitions: Integer;
        Paye: Decimal;
        SHIF: Decimal;
        NSSF: Decimal;
        PayrollProcessing: Codeunit "Payroll Processing";

    local procedure IanCheckIfEmployeeHasOutstandingSalaryAdavance(EmpNo: Code[20]): Boolean
    var
        EmployeeLedgerEntry: Record "Employee Ledger Entry";
        SalaryAdvanceRepSchedule: Record "Salary Advance Rep. Schedule";
    begin
        EmployeeLedgerEntry.Reset();
        EmployeeLedgerEntry.SetRange("Employee No.", EmpNo);
        EmployeeLedgerEntry.SetRange("Reason Code", 'SALADV');
        EmployeeLedgerEntry.SetRange(Open, true);
        exit(EmployeeLedgerEntry.FindFirst);
    end;

    local procedure IsOnLongTermContract(EmpNo: Code[20])
    begin
        // EmployeeContractDetails.Reset();
        // EmployeeContractDetails.SETRANGE("Contract Status",EmployeeContractDetails."Contract Status"::Active);
        // EmployeeContractDetails.SETRANGE("Employee No",EmpNo);
        // IF EmployeeContractDetails.FindFirst() then
        //  BEGIN
        //    IF
        //      ERROR('You are not eligible for salary advance');
        //  END ELSE
        //    ERROR('No active contract was found');
    end;
}

