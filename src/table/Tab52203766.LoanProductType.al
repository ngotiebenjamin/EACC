table 52203766 "Loan Product Type"
{
    Caption = 'Loan Product Type';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; "Interest Rate"; Decimal)
        {
            Caption = 'Interest Rate';
        }
        field(4; "Maximum Amount"; Decimal)
        {
            Caption = 'Maximum Amount';
        }
        field(5; "Maximum Installments"; Decimal)
        {
            Caption = 'Maximum Installments';
        }
        field(6; InActive; Boolean)
        {
            Caption = 'Active';
        }
        field(7;"Rate Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Amortised,Straight Line,Reducing Balance';
            OptionMembers = Amortised,"Straight Line","Reducing Balance";
        }
        field(8;"Request Type"; Enum "Request Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Request Type';
        }
        // {
        //                OptionCaption = ' ,Imprest,Surrender,Claim,Petty Cash,Staff_Board Allowance,Re-imbursement,Salary Advance,Car Loan,Mortgage';
        //     OptionMembers = " ",Imprest,Surrender,Claim,"Petty Cash","Staff_Board Allowance","Re-imbursement","Salary Advance","Car Loan",Mortgage;
        // }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
