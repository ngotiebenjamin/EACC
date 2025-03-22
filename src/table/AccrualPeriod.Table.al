table 52203426 "Accrual Period"
{
    Caption = 'Accounting Period';
    LookupPageID = "Accrual Periods";

    fields
    {
        field(1; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            NotBlank = true;
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                Name := Format("Starting Date", 0, Text000);
            end;
        }
        field(2; Name; Text[10])
        {
            Caption = 'Name';
            DataClassification = CustomerContent;
        }
        field(3; "New Fiscal Year"; Boolean)
        {
            Caption = 'New Fiscal Year';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                TestField("Date Locked", false);
                if "New Fiscal Year" then begin
                    if not InvtSetup.Get then
                        exit;
                    "Average Cost Calc. Type" := InvtSetup."Average Cost Calc. Type";
                    "Average Cost Period" := InvtSetup."Average Cost Period";
                end else begin
                    "Average Cost Calc. Type" := "Average Cost Calc. Type"::" ";
                    "Average Cost Period" := "Average Cost Period"::" ";
                end;
            end;
        }
        field(4; Closed; Boolean)
        {
            Caption = 'Closed';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(5; "Date Locked"; Boolean)
        {
            Caption = 'Date Locked';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(5804; "Average Cost Calc. Type"; Enum "Average Cost Calculation Type")
        {
            //AccessByPermission = TableData Item = R;
            DataClassification = CustomerContent;
            Caption = 'Average Cost Calc. Type';
            Editable = false;
        }
        field(5805; "Average Cost Period"; Option)//Enum "Average Cost Period Type")
        {
            //AccessByPermission = TableData Item = R;
            DataClassification = CustomerContent;
            Caption = 'Average Cost Period';
          //  Editable = false;
            OptionCaption = ' ,Day,Week,Month,Quarter,Year,Accounting Period';
            OptionMembers = " ",Day,Week,Month,Quarter,Year,"Accounting Period";
        }
        field(5806; "Calender Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Starting Date", "Calender Code")
        {
        }
        key(Key2; "New Fiscal Year", "Date Locked")
        {
        }
        key(Key3; Closed)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(Brick; "Starting Date", Name, "New Fiscal Year", Closed)
        {
        }
    }

    trigger OnDelete()
    begin
        //TESTFIELD("Date Locked",FALSE);
    end;

    trigger OnInsert()
    begin
        AccountingPeriod2 := Rec;
        if AccountingPeriod2.Find('>') then
            AccountingPeriod2.TestField("Date Locked", false);
    end;

    trigger OnRename()
    begin
        // TESTFIELD("Date Locked",FALSE);
        // AccountingPeriod2 := Rec;
        // IF AccountingPeriod2.FIND('>') THEN
        //  AccountingPeriod2.TESTFIELD("Date Locked",FALSE);
    end;

    var
        Text000: Label '<Month Text>';
        AccountingPeriod2: Record "Accrual Period";
        InvtSetup: Record "Inventory Setup";

    //[Scope('Personalization')]
    procedure UpdateAvgItems()
    var
        ChangeAvgCostSetting: Codeunit "Change Average Cost Setting";
    begin
        //ChangeAvgCostSetting.UpdateAvgCostFromAccPeriodChg(Rec);
    end;

    //[Scope('Personalization')]
    procedure GetFiscalYearEndDate(ReferenceDate: Date): Date
    var
        AccountingPeriod: Record "Accounting Period";
    begin
        if AccountingPeriod.IsEmpty then
            exit(CalcDate('<CY>', ReferenceDate));
        AccountingPeriod.SetRange("New Fiscal Year", true);
        AccountingPeriod.SetRange("Starting Date", 0D, ReferenceDate);
        if AccountingPeriod.FindLast then
            AccountingPeriod.SetRange("Starting Date");
        if AccountingPeriod.Find('>') then
            exit(AccountingPeriod."Starting Date" - 1);
    end;

    //[Scope('Personalization')]
    procedure GetFiscalYearStartDate(ReferenceDate: Date): Date
    var
        AccountingPeriod: Record "Accounting Period";
    begin
        if AccountingPeriod.IsEmpty then
            exit(CalcDate('<-CY>', ReferenceDate));
        AccountingPeriod.SetRange("New Fiscal Year", true);
        AccountingPeriod.SetRange("Starting Date", 0D, ReferenceDate);
        if AccountingPeriod.FindLast then
            exit(AccountingPeriod."Starting Date")
    end;
}

