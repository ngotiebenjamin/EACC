table 52203821 "Type of Employee"
{
    Caption = 'Type of Employee';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Type of Employee"; Option)
        {
             OptionCaption = 'Permanent,Contract,Secondnment,Attachment,Intern,Casual,Short Term,Commissioner';
            OptionMembers = Permanent,Contract,Secondment,Seconded,Intern,Casual,"Short Term",Board;
        }
        field(2; "No series"; Code[20])
        {
            Caption = 'No series';
            TableRelation = "No. Series";
        }
    }
    keys
    {
        key(PK; "Type of Employee")
        {
            Clustered = true;
        }
    }
}
