table 52203623 "Medical Adjustment Details"
{
    // =====================================================================
    // TechnoBrain Pvt Ltd.
    // =====================================================================
    // Component   Version  Date       User
    // =====================================================================
    // LM            1.0      25/10/2016 VKP
    //                      - Initial Version
    // =====================================================================


    fields
    {
        field(1; "No."; Code[20])
        {
        }
        field(4; "Employee No."; Code[20])
        {
            TableRelation = Employee;
        }
        field(6; "Processed Date"; Date)
        {
        }
        field(7; "Employee Name"; Text[30])
        {
            Editable = false;
        }
        field(8; "Leave Code"; Code[20])
        {
            TableRelation = "Medical Cover Types";
        }
        field(9; "No. Of Leaves"; Decimal)
        {
        }
        field(10; "Department Code"; Code[20])
        {
        }
    }

    keys
    {
        key(Key1; "No.", "Employee No.", "Leave Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        gRecEmployee: Record Employee;
        gRecLeaveAdjustmentHeader: Record "Leave Adjustment Header";
}

