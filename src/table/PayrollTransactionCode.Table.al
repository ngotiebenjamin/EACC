table 52203664 "Payroll Transaction Code"
{
    DrillDownPageID = "Payroll Transaction Codes";
    LookupPageID = "Payroll Transaction Codes";

    fields
    {
        field(1; "Transaction Code"; Code[20])
        {

        }
        field(3; "Transaction Name"; Text[100])
        {
            Description = 'Description';
        }
        field(4; "Balance Type"; Option)
        {
            Description = 'None,Increasing,Reducing';
            OptionMembers = "None",Increasing,Reducing;
        }
        field(5; "Transaction Type"; Enum "Payroll Transaction Type")
        {
            //Description = 'Income,Deduction';
            // OptionMembers = Income,Deduction,"Company Deduction";
        }
        field(6; Frequency; Option)
        {
            Description = 'Fixed,Varied';
            OptionMembers = "Fixed",Varied;
        }
        field(7; "Is Cash"; Boolean)
        {
            Description = 'Does staff receive cash for this transaction';
        }
        field(8; Taxable; Boolean)
        {
            Description = 'Is it taxable or not';

            trigger OnValidate()
            begin

                //TESTFIELD("Transaction Type","Transaction Type"::Income);
            end;
        }
        field(9; "Is Formula"; Boolean)
        {
            Description = 'Is the transaction based on a formula';
        }
        field(10; Formula; Text[200])
        {
            Description = '[Formula] If the above field is "Yes", give the formula';
        }
        field(16; "Amount Preference"; Option)
        {
            Description = 'Either (Posted Amount), (Take Higher) or (Take Lower)';
            OptionMembers = "Posted Amount","Take Higher","Take Lower ";
        }
        field(18; "Special Transactions"; Option)
        {
            Description = 'Represents all Special Transactions';
            OptionCaption = 'None,Defined Contribution,Home Ownership Savings Plan,Life Insurance,Owner Occupier Interest,Prescribed Benefit,Salary Arrears,Staff Loan (Interest Varies),Value of Quarters,Mortgage,Pension,Mortgage Relief,Imprest Recovery,NITA,Salary Adv Recovery,Gratuity,Overtime,Final Payment,Acting Allowance,Uncleared Items,Final Payent(Income)';
            OptionMembers = "None","Defined Contribution","Home Ownership Savings Plan","Life Insurance","Owner Occupier Interest","Prescribed Benefit","Salary Arrears","Staff Loan (Interest Varies)","Value of Quarters",Mortgage,Pension,"Mortgage Relief","Imprest Recovery",NITA,"Salary Adv Recovery",Gratuity,Overtime,"Final Payment","Acting Allowance","Uncleared Items","Final Payent(Income)";
        }
        field(21; "Deduct Premium"; Boolean)
        {
            Description = '[Insurance] Should the Premium be treated as a payroll deduction?';
        }
        field(26; "Interest Rate"; Decimal)
        {
            Description = '[Loan] If above is "Yes", give the interest rate';
        }
        field(28; "Repayment Method"; Option)
        {
            Description = '[Loan] Reducing,Straight line';
            OptionMembers = Reducing,"Straight line",Amortized;
        }
        field(29; "Fringe Benefit"; Boolean)
        {
            Description = '[Loan] should the loan be treated as a Fringe Benefit?';
        }
        field(30; "Employer Deduction"; Boolean)
        {
            Description = 'Caters for Employer Deductions';
        }
        field(31; isHouseAllowance; Boolean)
        {
        }
        field(32; "Include Employer Deduction"; Boolean)
        {
        }
        field(33; "Is Formula for employer"; Text[200])
        {
        }
        field(34; "Transaction Code old"; Code[50])
        {
        }
        field(35; "GL Account"; Code[50])
        {
            Description = 't';
            TableRelation = "G/L Account"."No.";
        }
        field(36; "GL Employee Account"; Code[50])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(37; "coop parameters"; Option)
        {
            Caption = 'Other Categorization';
            OptionMembers = "none",shares,loan,"loan Interest","Emergency loan","Emergency loan Interest","School Fees loan","School Fees loan Interest",Welfare,Pension,NSSF,Overtime,"Benevolent Fund",SHIF;
        }
        field(38; "IsCoop/LnRep"; Boolean)
        {
        }
        field(39; "Deduct Mortgage"; Boolean)
        {
        }
        field(40; Subledger; Option)
        {
            OptionMembers = " ",Customer,Vendor,Credit,Savings;
        }
        field(41; Welfare; Boolean)
        {
        }
        field(42; CustomerPostingGroup; Code[20])
        {
            TableRelation = "Customer Posting Group".Code;
        }
        field(210; "Previous Month Filter"; Date)
        {
            FieldClass = FlowFilter;
            TableRelation = "Payroll Periods"."Start Date";
        }
        field(211; "Current Month Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(212; "Prev. Amount"; Decimal)
        {
            FieldClass = Normal;
        }
        field(213; "Curr. Amount"; Decimal)
        {
            FieldClass = Normal;
        }
        field(219; "Transaction Category"; Option)
        {
            OptionCaption = ' ,Housing,Transport,Other Allowances,NHF,Pension,Company Loan,Housing Deduction,Personal Loan,Inconvinience,Bonus Special,Other Deductions,Overtime,Entertainment,Leave,Utility,Other Co-deductions,Car Loan,Call Duty,Co-op,Lunch,Compassionate Loan';
            OptionMembers = " ",Housing,Transport,"Other Allowances",NHF,Pension,"Company Loan","Housing Deduction","Personal Loan",Inconvinience,"Bonus Special","Other Deductions",Overtime,Entertainment,Leave,Utility,"Other Co-deductions","Car Loan","Call Duty","Co-op",Lunch,"Compassionate Loan";
        }
        field(220; "Employee Code Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Employee."No.";
        }
        field(221; Suspended; Boolean)
        {
        }
        field(222; "Include in Net"; Boolean)
        {
        }
        field(223; "Taxable Percentage"; Decimal)
        {
        }
        field(224; "No. Series"; Code[20])
        {
        }
        field(225; "IsTraining Deduction"; Boolean)
        {
        }
        field(226; "Is Salary Advance"; Boolean)
        {
        }
        field(227; "Is Income/Deduction"; Boolean)
        {
        }
        field(228; "iTax Grouping"; Option)
        {
            OptionMembers = " ","Housing Allowances","Transport Allowance",OT,"Directors Fees";
        }
        field(229; "Is HR Loan"; Boolean)
        {
        }
        field(39003900; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                "Global Dimension 1 Name" := '';
                DimensionValue.Reset();
                DimensionValue.SetRange(DimensionValue.Code, "Global Dimension 1 Code");
                if DimensionValue.Find('-') then begin
                    "Global Dimension 1 Name" := DimensionValue.Name;
                end;
            end;
        }
        field(39003901; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                // "Global Dimension 2 Name":='';
                // DimensionValue.Reset();
                // DimensionValue.SETRANGE(DimensionValue.Code,"Global Dimension 2 Code");
                // IF DimensionValue.FIND('-') THEN BEGIN
                //   "Global Dimension 2 Name":=DimensionValue.Name;
                // END;
            end;
        }
        field(39003930; "Global Dimension 1 Name"; Text[60])
        {
            Editable = false;
        }
        field(39003931; "Global Dimension 2 Name"; Text[60])
        {
            Editable = false;
        }
        field(39003933; "IsTransfer Allowance"; Boolean)
        {
        }
        field(39003934; "IsLeave Allowance"; Boolean)
        {
        }
        field(39003935; "IsActing Allowance"; Boolean)
        {
        }
        field(39003940; "Group Code"; Code[20])
        {
        }
        field(39003941; "Group Description"; Text[50])
        {
        }
        field(39003942; "Loan Product Type"; Code[20])
        {
        }
        field(39003943; "Based on Loans"; Boolean)
        {
        }
        field(39003944; "Interest Code"; Code[20])
        {
        }
        field(39003945; "Interest Percentage"; Decimal)
        {
        }
        field(39003946; "Exempt Pension"; Boolean)
        {
        }
        field(39003947; "Is Pension"; Boolean)
        {
        }
        field(39003948; "Salary Recovery"; Boolean)
        {
        }
        field(39003949; "P10 Allowance Type"; Option)
        {
            OptionCaption = ' ,House,Transport,Leave,Over Time,Directors Fee';
            OptionMembers = " ",House,Transport,Leave,"Over Time","Directors Fee";
        }
        field(39003950; "Subject To Suspension"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(39003951; "Percentage To Hold"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(39003952; "Principal Loan"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Payroll Transaction Code"."Transaction Code" WHERE("Transaction Type" = CONST(Deduction),
                                                                                 "coop parameters" = CONST(loan));
        }
        field(39003953; "For Every Employee"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(39003954; Amount; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(39003955; "CBS Loan Instruction"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'None,Combine Loan And Interest,Separate Loan And Interest';
            OptionMembers = "None","Combine Loan And Interest","Separate Loan And Interest";
        }
        field(39003956; "Employee Category"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Long Term,Short Term,Both';
            OptionMembers = " ","Long Term","Short Term",Both;
        }
        field(39003957; "Specific Month"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(39003958; "Has Upper Limit"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(39003959; "Upper Limit"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(39003960; "Do not prorate"; Decimal)
        {
            DataClassification = CustomerContent;
        }
         field(39003961; "Basic Pay"; Boolean)
        {
            trigger OnValidate()
            var
            Earnings: Record "Payroll Transaction Code";
            begin
                Rec.TestField("Transaction Type", "Transaction Type"::Income);
                Earnings.Reset();
                Earnings.SetFilter("Transaction Code",'<>%1',"Transaction Code");
                Earnings.SetRange("Basic Pay",true);
                if Earnings.FindFirst() then
                Error(StrSubstNo('%1 is already set as Basic Pay. There can only be one Basic Pay',Earnings."Transaction Name"));
            end;
        }
        field(39003962;PAYE;Boolean)
        {
            trigger OnValidate()
            var
            Deductions: Record "Payroll Transaction Code";
            begin
                Rec.TestField("Transaction Type", "Transaction Type"::Deduction);
                Deductions.Reset();
                Deductions.SetFilter("Transaction Code",'<>%1',"Transaction Code");
                Deductions.SetRange(PAYE,true);
                if Deductions.FindFirst() then
                Error(StrSubstNo('%1 is already set as PAYE. There can only be one PAYE',Deductions."Transaction Name"));
            end;
        }
        field(39003963;Statutory; Boolean)
        {
        }
        field(39003964; "Relief Code"; Code[20])
        {
            TableRelation = "Payroll Transaction Code"."Transaction Code" where("Transaction Type" =Const(Income));
        }
        field(39003965; "Show on Payroll Summary"; Boolean)
        {
        }
        field(39003966; "Non-Regular Pay"; Boolean)
        {
        }
        field(39003967; "Calculation Method"; Enum "Payroll Calculation Method")
        {
            trigger OnValidate()
            begin
                if "Calculation Method" = "Calculation Method"::Formula then
                begin
                 Validate("Is Formula",true);
                end;
            end;
        }
        
        field(39003968; "Bracket Table"; Code[10])
        {
            TableRelation = "Bracket Table"."Table Code";
        }
         field(39003969; "Non-Cash Benefit"; Boolean)
        {
            Description = 'Does staff not receive cash for this transaction';
        }
        field(39003970; "Reduces Taxable Pay"; Boolean)
        {
            Description = 'Reduces Taxable Pay';
        }
        field(39003971;"Exempt Interest";Boolean)
        {
            Description = 'Exempt Interest';
        }
        field(39003972; "P10 Transaction Type"; Enum "P10 Transaction Type")
        {

        //    OptionMembers = " ",Basic,House,Transport,Leave,"Over Time","Directors Fee","Lump Sum Payment","Other Allowance","Non-Cash Benefit",Meals,"Health Insurance","Pension Contribution","Post Retirement Medical Scheme","Housing Levy","Mortgage Interest","Taxable Pay",PAYE,"Insurance Relief","Precalc Paye";
        // OptionCaption = ' ,Basic,House,Transport,Leave,Over Time,Directors Fee,Lump Sum Payment,Other Allowance,Non-Cash Benefit,Meals,Health Insurance,Pension Contribution,Post Retirement Medical Scheme,Housing Levy,Mortgage Interest,Taxable Pay,PAYE,Insurance Relief,Precalc Paye';
        }
        field(3900973;"Applies To Secondary Employee"; Boolean)
        {
            Description = 'Does this transaction apply to secondary employment';
        }
        field(39003974; Blocked; Boolean)
        {
           Caption = 'Obsolete';
           Description = 'This transaction code is obsolete and should not be used in new transactions.';
        }
        field(39003975;"Parent Transaction Code"; Code[20])
        {
            Description = 'Parent Transaction Code';
            TableRelation = "Payroll Parent Transaction"."Transaction Code";
            trigger OnValidate()
            var
                ParentTransaction: Record "Payroll Parent Transaction";
            begin
                if ParentTransaction.Get("Parent Transaction Code") then begin
                    Rec."GL Account" := ParentTransaction."G/L Account";
                end;
            end;
        }
        
    }

    keys
    {
        key(Key1; "Transaction Code")
        {
        }
        key(Key2; "Transaction Name")
        {
        }
        key(Key3; "Transaction Type")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Transaction Code", "Transaction Name")
        {
        }
    }

    trigger OnInsert()
    begin
        /*
        IF "Transaction Type" = "Transaction Type"::Deduction THEN
        BEGIN
          IF "Transaction Code" = '' THEN
          BEGIN
              HRSetup.GET;
              HRSetup.TESTFIELD(HRSetup."PR Deduction Nos.");
              NoSeriesMgt.InitSeries(HRSetup."PR Deduction Nos.",xRec."No. Series",0D,"Transaction Code","No. Series");
          END;
        END;
        
        IF "Transaction Type" = "Transaction Type"::Income THEN
        BEGIN
          IF "Transaction Code" = '' THEN
          BEGIN
              HRSetup.GET;
              HRSetup.TESTFIELD(HRSetup."PR Allowances Nos.");
              NoSeriesMgt.InitSeries(HRSetup."PR Allowances Nos.",xRec."No. Series",0D,"Transaction Code","No. Series");
          END;
        END;
        */

    end;

    var
        PRTransCodes: Record "Payroll Period Transaction";
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        DimensionValue: Record "Dimension Value";
}

