tableextension 52203436 "Workflow User Group Member" extends "Workflow User Group Member"
{
    fields
    {
        field(50001; "Sender Name"; Code[50])
        {
            TableRelation = "User Setup"."User ID";
        }
    }

}