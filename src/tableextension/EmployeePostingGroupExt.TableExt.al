tableextension 52203428 "Employee Posting Group Ext" extends "Employee Posting Group"
{
    fields
    {
        field(50000; "Salary Account"; Code[20])
        {
            
            TableRelation = "G/L Account";
        }
        field(50001; "Income Tax Account"; Code[20])
        {
            
            TableRelation = "G/L Account";
        }
        field(50002; "Net Salary Payable"; Code[20])
        {
            
            TableRelation = "G/L Account";
        }
        field(50003; "NSSF Employer Account"; Code[20])
        {
            
            TableRelation = "G/L Account";
        }
        field(50004; "Pension Employer Acc"; Code[20])
        {
            
            TableRelation = "G/L Account";
        }
        field(50005; "Gratuity Account"; Code[20])
        {
            
            TableRelation = "G/L Account"."No.";
        }
        field(50006; "National Housing Fund"; Code[20])
        {
            
            TableRelation = "G/L Account"."No.";
        }
        field(50007; "NSSF Employee"; Code[20])
        {
            
            TableRelation = "G/L Account"."No.";
        }
        field(50008; "SHIF Account"; Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(50009;"Nature Of Employment"; Enum "Nature Of Employment")
        {
            Caption = 'Terms of Employment';
        }
        field(50010;Description;Text[100])
        {
            Caption = 'Description';
          
        }

    }
     fieldgroups
    {
        addlast(DropDown;Code,Description)
        {

        }
        addlast(Brick;Code,Description)
        {
           
        }
    }
}