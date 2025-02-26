pageextension 52203428 "Employee Relatives Ext" extends "Employee Relatives"
{
    layout
    {
        modify("First Name")
        {
            Caption = 'Full Name';
        }
        modify("Phone No.")
        {
            ShowMandatory = true;
        }
        addbefore("Relative Code")
        {
            field("Employee No."; Rec."Employee No.")
            {
                ApplicationArea = All;
            }
        }
        addbefore(Comment)
        {
            field("ID/Birth Certificate No."; Rec."ID/Birth Certificate No.")
            {
                ApplicationArea = All;
            }
            field("Email Address"; Rec."Email Address")
            {
                ApplicationArea = All;
            }
            field(Entitlement; Rec.Entitlement)
            {
                ApplicationArea = All;
            }
            field(Gender; Rec.Gender)
            {
                ApplicationArea = All;
            }
            field("Date of Birth"; Rec."Date of Birth")
            {
                ApplicationArea = All;
            }
            field(Age; Rec.Age)
            {
                ApplicationArea = All;
            }
        }

    }
    trigger OnClosePage()
    var
        Relatives: Record "Employee Relative";
    begin
        Relatives.Reset();
        Relatives.SetRange("Employee No.", Rec."Employee No.");
        Relatives.SetRange("Phone No.", '');
        if Relatives.FindSet() then Error('Please Provide phone No for ' + Relatives."First Name");
    end;
}