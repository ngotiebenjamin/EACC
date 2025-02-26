table 52203550 "Hr Notification Setup"
{

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Probation Dismisal"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(3; "Contract Renewal Long"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Contract Renewal Short"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(5; "COC Reminders"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Human Resources Head"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Probation Objective Reminder"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(8; "Probation Objective Final"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Probation Appraisal Reminder"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(10; "Probation Appraisal Final"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(11; "Objective Reminder Supervisor"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(12; "Objective Final Supervisor"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(13; "Probation Due"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(14; "New Join Reminders"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(15; "Objective Submission"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(16; "Annual Objectives Supervisor"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(17; "Annual Supervisor Follow Up"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(18; "Dependant Age Limit"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(19; "Expetriates Permits Expiry"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(20; "Retirement 1st Reminder"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(21; "Retirement 2nd Reminder"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(22; "Retirement 3rd Reminder"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(23; "Approval Reminder"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(24; Clearance; DateFormula)
        {
            DataClassification = CustomerContent;
        }
         field(25; "LT Contract Exp HR Not Period";Code[20])
        {
            
        }
        field(26; "ST Contract Exp HR Not Period";Code[20])
        {
            
        }
        field(27; "Employee Exit Not. Period"; Code[50])
        {
          Caption = 'Employee Exit Notification Period';  
        }
        field(28; "Leave Days To Notify"; Decimal)
        {
            Caption = 'Leave Days To trigger Notification';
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

