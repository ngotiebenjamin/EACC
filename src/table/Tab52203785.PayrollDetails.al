table 52203785 "Payroll Details"
{
    Caption = 'Payroll Details';
   // DataPerCompany = false;
  
    
    fields
    {
        field(1; ID; Integer)
        {
            Caption = 'ID';
        }
        field(2; IDENTIFIER; Code[50])
        {
            Caption = 'IDENTIFIER';
        }
        field(3; ACCOUNTNUMBER; Code[50])
        {
            Caption = 'ACCOUNTNUMBER';
        }
        field(4; AMOUNT; Decimal)
        {
            Caption = 'AMOUNT';
            DecimalPlaces = 2;
        }
        field(5; PAYEE; Text[150])
        {
            Caption = 'PAYEE';
        }
    }
    keys
    {
        key(PK;IDENTIFIER,ID)
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        PayrollDetails: Record "Payroll Details";
        begin
            PayrollDetails.Reset();
            PayrollDetails.SetRange("IDENTIFIER", "IDENTIFIER");
            if PayrollDetails.FindLast() then
                Rec.ID := PayrollDetails.ID + 1
                else
                Rec.ID := 1;
        end;

}
