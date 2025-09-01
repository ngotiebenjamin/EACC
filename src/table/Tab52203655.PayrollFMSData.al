table 52203655 "Payroll FMS Data"
{

    fields
    {
        field(1; "Journal Template Name"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Journal Batch Name"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Document Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Payment,Invoice,Credit Memo,Finance Charge Memo,Reminder,Refund';
            OptionMembers = " ",Payment,Invoice,"Credit Memo","Finance Charge Memo",Reminder,Refund;
        }
        field(5; "Document Number"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Account Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Employee';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee;
        }
        field(7; "Account Number"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Fund code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Speed Key Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Activity Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Line Item code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(12; "Location code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(13; PIBUDHLD; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(14; "Payroll Number"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(15; RESTRICTIONS; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(16; SUBAWARD; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(17; Blank; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(18; "External Document Number"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(19; Description; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(20; Amount; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(21; "Budget Plan Number"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(22; "Currency Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(23; "Allocation No"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(24; "Balancing Account Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Employee';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee;
        }
        field(25; "Balancing Account Number"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(26; "Applies To Document Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Payment,Invoice,Credit Memo,Finance Charge Memo,Reminder,Refund';
            OptionMembers = " ",Payment,Invoice,"Credit Memo","Finance Charge Memo",Reminder,Refund;
        }
        field(27; "Applies To Document Number"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(28; "Amount Local currency"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(29; "Currency Factor"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(30; "Nature of transaction"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(31; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(32; "Inserted On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(33; Sent; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(34; "Sent On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Journal Template Name")
        {
        }
    }

    fieldgroups
    {
    }
}

