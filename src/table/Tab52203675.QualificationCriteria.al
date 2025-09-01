table 52203675 "Qualification Criteria"
{

    fields
    {
        field(1; "Requisition No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; Criteria; Enum "Qualification Criteria Type")
        {
            DataClassification = CustomerContent;
            // OptionCaption = ' ,Qualifications,Experience,Sector,Age,Gender';
            // OptionMembers = " ",Qualifications,Experience,Sector,Age,Gender;
        }
        field(3; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(4; "End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(5; Gender; Enum "Employee Gender")
        {
            DataClassification = CustomerContent;
            // OptionCaption = ' ,Male,Female';
            // OptionMembers = " ",Male,Female;
        }
        field(6; "Period in years"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Prefered Sector"; Text[50])
        {
            DataClassification = CustomerContent;

            TableRelation = if (Criteria = const(Experience)) "Experience Sector"
            else if (Criteria = const(Qualifications)) "Academic Sectors";
        }
        field(8; Used; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(9; Level; Text[50])
        {
            TableRelation = if (Criteria=const(Qualifications)) "Education Level";
        }
    }

    keys
    {
        key(Key1; "Requisition No", Criteria)
        {
        }
    }

    fieldgroups
    {
    }
}

