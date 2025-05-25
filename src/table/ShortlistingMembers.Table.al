table 52203692 "Shortlisting Members"
{
    LookupPageId = "Shortlisting Committee Members";
    DrillDownPageId = "Shortlisting Committee Members";
    fields
    {
        field(1; "ShortList No"; Code[20])
        {

        }
        field(2; "Commitee No"; Code[20])
        {

            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Empl.Get("Commitee No") then begin
                    "Employee Name" := Empl.FullName();
                    Designation := Empl."Job Description";
                end;

            end;
        }
        field(3; "Employee Name"; Text[70])
        {

        }
        field(4; "Invite Status"; Option)
        {

            OptionCaption = 'New,In Progress,Submitted';
            OptionMembers = New,"In Progress",Submitted;
        }
        field(5; Designation; Text[100])
        {
            Caption = 'Designation';
        }
        field(6; Role; Enum "Committee Role")
        {
            Caption = 'Role';
            trigger OnValidate()
            var
                ShortlistingMembers: Record "Shortlisting Members";
            begin
                if Rec.Role = Rec.Role::Chairperson then begin
                    ShortlistingMembers.Reset();
                    ShortlistingMembers.SetRange("ShortList No", "ShortList No");
                    ShortlistingMembers.SetFilter("Commitee No", '<>%1', "Commitee No");
                    ShortlistingMembers.SetRange(Role, ShortlistingMembers.Role::Chairperson);
                    if ShortlistingMembers.FindFirst() then
                        Error('There is already a Chairperson for the Shortlisting Committee %1', "ShortList No");
                end;
                if Rec.Role = Rec.Role::Secretary then begin
                    ShortlistingMembers.Reset();
                    ShortlistingMembers.SetRange("ShortList No", "ShortList No");
                    ShortlistingMembers.SetFilter("Commitee No", '<>%1', "Commitee No");
                    ShortlistingMembers.SetRange(Role, ShortlistingMembers.Role::Secretary);
                    if ShortlistingMembers.FindFirst() then
                        Error('There is already a Secretary for the Shortlisting Committee %1', "ShortList No");
                end;
            end;
        }
        field(7; "No. of Members"; Integer)
        {
            Caption = 'No. of Members';
            fieldclass = FlowField;
            CalcFormula = Count("Shortlisting Members" where("ShortList No" = FIELD("ShortList No")));
        }
    }

    keys
    {
        key(Key1; "ShortList No", "Commitee No")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "ShortList No", "Commitee No", "Employee Name", Designation, Role)
        {
            Caption = 'Drop Down';
        }
        fieldgroup(Brick; "ShortList No", "Commitee No", "Employee Name", Designation, Role)
        {
            Caption = 'Details';
        }
    }

    var
        Empl: Record Employee;
}

