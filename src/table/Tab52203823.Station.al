table 52203823 Station
{
    Caption = 'Station';
    LookupPageId = Stations;
    DrillDownPageId = Stations;
    
    fields
    {
        field(1; Station; Code[50])
        {
            Caption = 'Station';
        }
    }
    keys
    {
        key(PK; Station)
        {
            Clustered = true;
        }
    }
}
