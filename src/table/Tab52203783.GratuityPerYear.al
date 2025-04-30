table 52203783 "Gratuity Per Year"
{
    Caption = 'Gratuity Per Year';
    TableType = Temporary;
    
    fields
    {
        field(1; Year; Integer)
        {
            Caption = 'Year';
        }
        field(2; Amount;Decimal )
        {
            Caption = 'Amount';
        }
    }
    keys
    {
        key(PK; Year)
        {
            Clustered = true;
        }
    }
}
