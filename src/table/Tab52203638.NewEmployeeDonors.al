table 52203638 "New Employee Donors"
{
    Caption = 'New Employee Grants';
    DrillDownPageID = "Employee Donors";
    LookupPageID = "Employee Donors";

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Donor Code"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Donor List"."Donor Code" WHERE(Status = CONST(Active));

            trigger OnValidate()
            begin
                if Donors.Get("Donor Code") then begin
                    "Donor Name" := Donors."Donor Name";
                    "Grant Start Date" := Donors."Grant Start Date";
                    "Grant End Date" := Donors."Grant End Date";
                    "Grant Activity" := Donors."Grant Activity";
                    "Grant Type" := Donors."Grant Type";
                    "Grant Status" := Donors.Status;
                end;
                // END ELSE BEGIN
                //  "Donor Name":='';
                //  "Grant Start Date":=0D;
                //  "Grant End Date":=0D;
                //  END;

                ContractChangeLines.Reset();
                ContractChangeLines.SetRange("Change No", Rec."Change No");
                ContractChangeLines.SetRange("Line No", "Contract Line No");
                ContractChangeLines.SetRange("Employee No", Rec."Employee No");
                ContractChangeLines.SetRange(Status, ContractChangeLines.Status::New);
                if ContractChangeLines.FindFirst() then begin
                    "Contract Grant Start Date" := ContractChangeLines."Contract Start Date";
                    "Contract Grant End Date" := ContractChangeLines."Contract End Date";
                    NewEmployeeDonors.Reset();
                    NewEmployeeDonors.SetRange("Change No", Rec."Change No");
                    NewEmployeeDonors.SetCurrentKey("Line No");
                    NewEmployeeDonors.SetAscending("Line No", true);
                    NewEmployeeDonors.SetRange("Employee No", Rec."Employee No");
                    NewEmployeeDonors.SetFilter("Line No", '<>%1', Rec."Line No");
                    NewEmployeeDonors.SetFilter("Donor Code",'<>%1','');
                    if NewEmployeeDonors.FindLast then begin
                        "Contract Grant Start Date" := CalcDate('1D', NewEmployeeDonors."Contract Grant End Date");
                        "Contract Grant End Date" := ContractChangeLines."Contract End Date";
                    end;
                end;
                if "Contract Grant End Date" > "Grant End Date" then
                    Error('The Contract End Date is after the Grant End Date');
            end;
        }
        field(3; "Donor Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(4; Percentage; Decimal)
        {
            DataClassification = CustomerContent;
            MaxValue = 100;
        }
        field(5; "Contract Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Contract Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Grant Start Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Grant Start Date" = 0D then
                    exit;

                Donors.Reset();
                Donors.SETRANGE("Donor Code", Rec."Donor Code");
                IF Donors.FindFirst() then BEGIN
                    IF "Grant Start Date" < Donors."Grant Start Date" THEN
                        ERROR('Grant start date cannot be less than %1', Donors."Grant Start Date");
                END;


                ContractChangeLines.Reset();
                ContractChangeLines.SetRange("Change No", Rec."Change No");
                ContractChangeLines.SetRange("Line No", "Contract Line No");
                if ContractChangeLines.FindFirst() then begin
                    //    IF ContractChangeLines."Contract Start Date"<"Grant Start Date" THEN
                    //      ERROR('Grant start date cannot be less than %1',ContractChangeLines."Contract Start Date");
                    //    IF ContractChangeLines."Contract End Date"<"Grant Start Date" THEN
                    //      ERROR('Grant start date cannot be higher than %1',ContractChangeLines."Contract End Date");
                    if ("Grant Start Date" >= ContractChangeLines."Contract Start Date") and ("Grant Start Date" < ContractChangeLines."Contract End Date") then
                        "Grant Status" := "Grant Status"::Active
                    else
                        "Grant Status" := "Grant Status"::Inactive;
                end;
            end;
        }
        field(8; "Grant End Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Grant End Date" = 0D then
                    exit;

                TestField("Grant Start Date");

                if "Grant Start Date" > "Grant End Date" then
                    Error('Start date cannot be higher than end date');

                ContractChangeLines.Reset();
                ContractChangeLines.SetRange("Change No", Rec."Change No");
                ContractChangeLines.SetRange("Line No", "Contract Line No");
                ContractChangeLines.SetRange(Status, ContractChangeLines.Status::New);
                if ContractChangeLines.FindFirst() then begin
                    if ContractChangeLines."Contract End Date" < "Grant End Date" then
                        Error('Grant end date cannot be less than %1', ContractChangeLines."Contract End Date");
                end;

                // Donors.Reset();
                // Donors.SETRANGE("Donor Code",Rec."Donor Code");
                // IF Donors.FindFirst() then
                //  BEGIN
                //    IF "Grant End Date">Donors."Grant End Date" THEN
                //      ERROR('Grant end date cannot be higher than %1',Donors."Grant End Date");
                //  END;
            end;
        }
        field(9; "Grant Activity"; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Grant Activities";
        }
        field(10; "Grant Type"; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Grant Types";
        }
        field(11; "Grant Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Active,Expired,Inactive';
            OptionMembers = " ",Active,Expired,Inactive;
        }
        field(13; "Contract Grant End Date"; Date)
        {
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                // if Rec."Contract Grant Start Date" <> 0D then begin
                //     EmployeeDonors.Reset();
                //     EmployeeDonors.SetFilter("Employee No", Rec."Employee No");
                //     EmployeeDonors.SETFILTER("Donor Code", '<>%1', Rec."Donor Code");
                //     EmployeeDonors.SetRange("Future Grant",Rec."Future Grant");
                //     if EmployeeDonors.FindSet() then begin
                //        // repeat
                //         CalcSums(Percentage);
                //         if Percentage > 100 then
                //         Error('Grants cannot exceed 100 percent');
                //             // if ((EmployeeDonors."Contract Grant Start Date" <= Rec."Contract Grant Start Date") and (EmployeeDonors."Contract Grant End Date" >= Rec."Contract Grant End Date")) or
                //             //   ((EmployeeDonors."Contract Grant End Date" >= Rec."Contract Grant Start Date") and (EmployeeDonors."Contract Grant End Date" <= Rec."Contract Grant End Date")) then
                //             //     Error('%1 is already slotted for the period between %2 and %3', EmployeeDonors."Donor Name",EmployeeDonors."Contract Grant Start Date", EmployeeDonors."Contract Grant End Date");
                //       //  until EmployeeDonors.Next = 0;
                //     end;
                // end;
            end;
        }
        field(14; "Contract Grant Start Date"; Date)
        {
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "Contract Grant End Date" <> 0D then
                    Validate("Contract Grant End Date");
            end;
        }
        field(70000; "Change No"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(70001; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(70002; "Future Grant"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Employee No", "Donor Code", "Contract Line No", "Contract Code", "Change No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Donors: Record "Donor List";
        ContractChangeLines: Record "Contract Change Lines";
        HasAnotherLine: Integer;
        NewEmployeeDonors: Record "New Employee Donors";
        EmployeeDonors: Record "New Employee Donors";
}

