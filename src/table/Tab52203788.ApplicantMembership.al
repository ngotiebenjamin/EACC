table 52203788 "Applicant Membership"
{
    LookupPageId = "Applicant Memberships";
    DrillDownPageId = "Applicant Memberships";
    fields
    {
        field(1; "Applicant No."; Code[20])
        {
            Caption = 'Applicant No.';
            
        }
        field(2; "Line No."; Integer)
        {
            //AutoIncrement = true;
            Caption = 'Line No.';
            
        }
        field(3; "Membership Body"; Text[150])
        {
            TableRelation = "Membership Body";
        }
    
        field(4; "Membership Category"; Text[100])
        {
            
            TableRelation = "Membership Category";
        }
        field(5; "Membership No"; Code[50])
        {
            
        }
        field(6; "Other Membership"; Text[100])
        {
            
        }
          field(7; "Document Link"; Text[200])
        {
            
            ExtendedDatatype = URL;
                trigger onValidate()
            begin
            if "Document Link" <> ''then
            Attached := True;
            end;
        }
        field(8; Attached; Boolean)
        {
            
        }
        field(9;"Renewal Frequency"; Text[50])
        {
            // OptionMembers = "Monthly", "Quarterly", "Annually";
            // Caption = 'Renewal Frequency';
            TableRelation = "Renewal Frequency";
            ValidateTableRelation=false;
        }
        
        field(11;"Renewal Cost"; Decimal)
        {
            Caption = 'Renewal Cost';
            DecimalPlaces = 0 : 2;
        }
    }
    keys
    {
        key(PK; "Applicant No.", "Line No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        ApplicantMembership: Record "Applicant Membership";
    begin
        ApplicantMembership.Reset();
        ApplicantMembership.SetRange("Applicant No.", "Applicant No.");
        if ApplicantMembership.FindLast() then
            "Line No." := ApplicantMembership."Line No." + 1
        else
        "Line No." := 1;
    end;
}
