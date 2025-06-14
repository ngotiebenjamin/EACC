table 52203550 "Hr Notification Setup"
{

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            
        }
        field(2; "Probation Dismisal"; DateFormula)
        {
            
        }
        field(3; "Contract Renewal Long"; DateFormula)
        {
            
        }
        field(4; "Contract Renewal Short"; DateFormula)
        {
            
        }
        field(5; "COC Reminders"; DateFormula)
        {
            
        }
        field(6; "Human Resources Head"; Text[100])
        {
            
        }
        field(7; "Probation Objective Reminder"; DateFormula)
        {
            
        }
        field(8; "Probation Objective Final"; DateFormula)
        {
            
        }
        field(9; "Probation Appraisal Reminder"; DateFormula)
        {
            
        }
        field(10; "Probation Appraisal Final"; DateFormula)
        {
            
        }
        field(11; "Objective Reminder Supervisor"; DateFormula)
        {
            
        }
        field(12; "Objective Final Supervisor"; DateFormula)
        {
            
        }
        field(13; "Probation Due"; DateFormula)
        {
            
        }
        field(14; "New Join Reminders"; DateFormula)
        {
            
        }
        field(15; "Objective Submission"; DateFormula)
        {
            
        }
        field(16; "Annual Objectives Supervisor"; DateFormula)
        {
            
        }
        field(17; "Annual Supervisor Follow Up"; DateFormula)
        {
            
        }
        field(18; "Dependant Age Limit"; DateFormula)
        {
            
        }
        field(19; "Expetriates Permits Expiry"; DateFormula)
        {
            
        }
        field(20; "Retirement 1st Reminder"; DateFormula)
        {
            
        }
        field(21; "Retirement 2nd Reminder"; DateFormula)
        {
            
        }
        field(22; "Retirement 3rd Reminder"; DateFormula)
        {
            
        }
        field(23; "Approval Reminder"; DateFormula)
        {
            
        }
        field(24; Clearance; DateFormula)
        {
            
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
        field(29;"Target Setting Reminder"; Code[100])
        {
            Caption = 'Target Setting Reminder';
        }
        field(30;"App Initialization Reminder"; Code[100])
        {
            Caption = 'Appraisal Initialization Reminder';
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

