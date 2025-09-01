table 52204402 "Type Of Employment"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Type Of Employment"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Permanent,Contract,Secondment,Attachment,Intern,Casual,Short Term,Commissioner';
            OptionMembers = Permanent,Contract,Secondment,Seconded,Intern,Casual,"Short Term",Board;
        }
    }

    keys
    {
        key(Key1; "Type Of Employment")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}