table 52203739 "Work Permits"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Permit No"; Code[50])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Permit No" = '' then
                    exit;
                WorkPermits.Reset();
                WorkPermits.SetRange("Permit No", Rec."Permit No");
                if WorkPermits.FindFirst() then
                    Error('work permit is already in use');
            end;
        }
        field(3; "Date of Issue"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if ("Date of Issue" = 0D) and ("Expiry Date" = 0D) then
                    exit;

                // IF "Date of Issue">"Expiry Date" THEN
                //  ERROR('Date of issue cannot be higher than expiry date');
            end;
        }
        field(4; "Expiry Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Expiry Date" = 0D then
                    exit;
                TestField("Date of Issue");
                //  IF "Date of Issue"<"Expiry Date" THEN
                //   ERROR('Date of issue cannot be higher than expiry date');

                if CalcDate('1Y', "Date of Issue") > "Expiry Date" then begin
                    if Employee.Get("Employee No") then
                        Employee."Long Term" := true
                end else begin
                    if Employee.Get("Employee No") then
                        Employee."Long Term" := false
                end;
            end;
        }
        field(5; "Renewal Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Permit Type"; Text[70])
        {
            DataClassification = CustomerContent;
            TableRelation = "Work Permit Types";
        }
        field(7; "File Number"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Permit Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Active,Renewed,Expired';
            OptionMembers = Active,Renewed,Expired;
        }
        field(9; "Effective Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(10; "Passport Number"; Code[15])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No", "Permit No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        WorkPermits: Record "Work Permits";
        Employee: Record Employee;
}

