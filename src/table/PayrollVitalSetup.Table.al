table 52203666 "Payroll Vital Setup"
{

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Tax Relief"; Decimal)
        {
            Description = '[Relief]';
        }
        field(3; "Insurance Relief"; Decimal)
        {
            Description = '[Relief]';
        }
        field(4; "Max Relief"; Decimal)
        {
            Description = '[Relief]';
        }
        field(5; "Mortgage Relief"; Decimal)
        {
            Description = '[Relief]';
        }
        field(6; "Max Pension Contribution"; Decimal)
        {
            Description = '[Pension]';
        }
        field(7; "Tax On Excess Pension"; Decimal)
        {
            Description = '[Pension]';
        }
        field(8; "Loan Market Rate"; Decimal)
        {
            Description = '[Loans]';
        }
        field(9; "Loan Corporate Rate"; Decimal)
        {
            Description = '[Loans]';
        }
        field(10; "Taxable Pay (Normal)"; Decimal)
        {
            Description = '[Housing]';
        }
        field(11; "Taxable Pay (Agricultural)"; Decimal)
        {
            Description = '[Housing]';
        }
        field(12; "SHIF Based on"; Option)
        {
            Description = '[SHIF] - Gross,Basic,Taxable Pay';
            OptionMembers = Gross,Basic,"Taxable Pay";
        }
        field(13; "NSSF Employee"; Decimal)
        {
            Description = '[NSSF]';
        }
        field(14; "NSSF Employer Factor"; Decimal)
        {
            Description = '[NSSF]';
        }
        field(15; "OOI Deduction"; Decimal)
        {
            Description = '[OOI]';
        }
        field(16; "OOI December"; Decimal)
        {
            Description = '[OOI]';
        }
        field(17; "Security Day (U)"; Decimal)
        {
            Description = '[Servant]';
        }
        field(18; "Security Night (U)"; Decimal)
        {
            Description = '[Servant]';
        }
        field(19; "Ayah (U)"; Decimal)
        {
            Description = '[Servant]';
        }
        field(20; "Gardener (U)"; Decimal)
        {
            Description = '[Servant]';
        }
        field(21; "Security Day (R)"; Decimal)
        {
            Description = '[Servant]';
        }
        field(22; "Security Night (R)"; Decimal)
        {
            Description = '[Servant]';
        }
        field(23; "Ayah (R)"; Decimal)
        {
            Description = '[Servant]';
        }
        field(24; "Gardener (R)"; Decimal)
        {
            Description = '[Servant]';
        }
        field(25; "Benefit Threshold"; Decimal)
        {
            Description = '[Servant]';
        }
        field(26; "NSSF Based on"; Option)
        {
            Description = '[NSSF] - Gross,Basic,Taxable Pay';
            OptionMembers = Gross,Basic,"Taxable Pay";
        }
        field(27; "Value Posting"; Decimal)
        {
        }
        field(28; "Disbled Tax Limit"; Decimal)
        {
        }
        field(29; "Minimum Relief Amount"; Decimal)
        {
        }
        field(30; "Secondary Tax Percentage"; Decimal)
        {
        }
        field(31; "Mortgage Relief Percentage"; Decimal)
        {
        }
        field(32; "NHF - Maximum Age"; DateFormula)
        {
        }
        field(34; "Leave Allowance Percentage"; Decimal)
        {
        }
        field(35; "Incremental percentage"; Decimal)
        {
        }
        field(36; "Max. Leave Allowance"; Decimal)
        {
        }
        field(37; "Acting Allowance Percentage"; Decimal)
        {
        }
        field(38; "Acting Allowance Based On"; Option)
        {
            OptionCaption = ' ,Basic Pay,Gross Pay';
            OptionMembers = " ","Basic Pay","Gross Pay";
        }
        field(39; "Acting Allowance Duration"; DateFormula)
        {
        }
        field(41; "Leave Allowance Based On"; Option)
        {
            OptionMembers = " ","Basic Pay","Gross Pay","Net Pay";
        }
        field(42; "Training Deduction Percentage"; Decimal)
        {
        }
        field(43; "Market Rate"; Decimal)
        {
        }
        field(39003942; "Based On Hours worked"; Option)
        {
            OptionCaption = ' ,BasedOnWorkedHrs';
            OptionMembers = " ",BasedOnWorkedHrs;

            trigger OnValidate()
            var
                i: Integer;
            begin
                /*
                HREmp.Reset();
                IF HREmp.FIND('-') THEN
                BEGIN
                    REPEAT
                         i:=i+1;
                        HREmp."Based On Hours worked":="Based On Hours worked";
                        HREmp.VALIDATE(HREmp."Based On Hours worked");
                         HREmp.MODIFY;
                    UNTIL HREmp.NEXT =0;
                    MESSAGE('%1 Employees Payroll will be calculated Based on attendance records',i);
                END;
                */

            end;
        }
        field(39003943; "Monthly Expected Work Hrs"; Decimal)
        {
        }
        field(39003944; prVitalSetup; Decimal)
        {
        }
        field(39003945; "Salary increment %"; Decimal)
        {
        }
        field(39003946; "Gratuity %"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(39003947; "NHF %"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(39003948; "Activate NHF"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(39003949; "NHF Based On"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Gross,Basic,Taxable Pay';
            OptionMembers = Gross,Basic,"Taxable Pay";
        }
        field(39003950; "Secondary Employee Tax %"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(39003951; "Graturity Percentage"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(39003952; "Weekdays Multiplier"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(39003953; "Monthly Working Days"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(39003954; "Weekend Multiplier"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(39003955; "Payroll Cut off Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(39003956; "Enable SHIF Relief"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(39003957; "SHIF Relief %"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(39003958; "Overtime Payroll Code"; Code[20])
        {
            TableRelation = "Payroll Transaction Code"."Transaction Code";
        }
         field(50129; "NSSF Tier I Code"; Code[50])
        {
            TableRelation = "Bracket Table"."Table Code";
        }
        field(50130; "NSSF Tier II Code"; Code[50])
        {
            TableRelation = "Bracket Table"."Table Code";
        }
        field(50135; "SHIF %"; Decimal)
        {
            
        }
        field(50136;"Gratuity Code";Code[50])
        {
            TableRelation = "Payroll Transaction Code"."Transaction Code";
        }
        field(50137;"Max Mortgage Relief";Decimal)
        {
            
        }
        field(50138;"Max Insurance Relief";Decimal)
        {
            
        }
        field(50139;"Gratuity PAYE Code";Code[50])
        {
            TableRelation = "Payroll Transaction Code"."Transaction Code";
        }
        field(50140;"Payroll Journal";Code[10])
        {
           TableRelation = "Gen. Journal Template".Name;
           ValidateTableRelation =false;
        }
        field(50141;"Payroll Journal Batch";Code[10])
        {
           TableRelation = "Gen. Journal Batch".Name where("Journal Template Name"= field("Payroll Journal"));
           ValidateTableRelation =false;
        }
        field(50142;"Basic Salary Account";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(50143;"Payroll Dimension 1 Code";Code[50])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." =const(1));
            CaptionClass = '1,1,1';
        }
        field(50144;"Payroll Dimension 2 Code";Code[50])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." =const(2));
            CaptionClass ='1,2,1';
        }
        field(50145;"Payroll Dimension 3 Code";Code[50])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." =const(3));
            CaptionClass ='1,1,2';
        }
        field(50146;"Net Pay Account";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(50147;"Payroll Account";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(50148;"Check Disability Certificate";Boolean)
        {
            DataClassification = CustomerContent;
        }

    }

    keys
    {
        key(Key1; "Primary Key")
        {
        }
    }

    fieldgroups
    {
    }
}

