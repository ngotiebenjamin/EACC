tableextension 52203430 "Employee Relative" extends "Employee Relative"
{
    fields
    {
        field(70000; "ID/Birth Certificate No."; Code[25])
        {
            DataClassification = CustomerContent;
        }
        field(70002; "Email Address"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(70003; Entitlement; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(70004; Gender; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Male,Female,Unknown';
            OptionMembers = " ",Male,Female,Unknown;
        }
        field(70005; "Date of Birth"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(70006; Age; Text[40])
        {
            DataClassification = CustomerContent;
        }
    }
}