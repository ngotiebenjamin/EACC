table 52203803 "R. Shortlisting Criteria"
{
    Caption = 'R. Shortlisting Criteria';
    LookupPageId = "Shortlisting Criteria";
    DrillDownPageId = "Shortlisting Criteria Card";
    
    fields
    {
        field(1; "Shortlist No."; Code[20])
        {
         
        }
        field(2; "Stage Code"; Code[50])
        {
            NotBlank = true;
            // TableRelation = "Recruitment Stage"."Recruitement Stage" where("Is Shortlisting" = const(true));
        }
        field(3; "Job ID"; Code[20])
        {
            TableRelation = "HR Jobs"."Job ID";
        }
        field(4; "Qualification Type"; Enum "Recruitment Qualification Type")
        {
        }
        field(5; Qualification; Text[150])
        {
            TableRelation = IF ("Qualification Type" = CONST(Academic)) "Academic Qualification".Qualification WHERE(Level = FIELD(Level))
            ELSE
            IF ("Qualification Type" = CONST(Professional)) "Professional Certificate".Certificate
            ELSE
            IF ("Qualification Type" = CONST(Membership)) "Membership Body"
            ELSE
            IF ("Qualification Type" = CONST("Affirmative Action")) "Affirmative Action"."Affirmative Action";
        }
      
        field(6; Level; Text[100])
        {
           
            TableRelation = IF ("Qualification Type" = CONST(Academic))  "Education Level".level
            ELSE
            IF ("Qualification Type" = CONST(Professional)) "Professional Level".Level
            ELSE
            IF ("Qualification Type" = CONST(Membership)) "Membership Category".Category;
           
        }
       

        field(7; "Qualification Description"; Text[250])
        {
           
        }
        
        field(8; Completed; Boolean)
        {
            Editable = false;
            Caption = 'Done';
        }
        field(9; "Final Stage"; Boolean)
        {
           
            trigger OnValidate()
            var
                CriteriaLines: Record "R. Shortlisting Criteria";
            begin
                CriteriaLines.Reset();
                CriteriaLines.SetRange("Shortlist No.","Shortlist No.");
                CriteriaLines.SetRange("Final Stage", true);
                IF CriteriaLines.FindFirst() and (CriteriaLines."Stage Code" <> "Stage Code") then
                    Error('There can only be one final stage');
            end;
        }
        field(10;Initialized; Boolean)
        {
            //Editable = false;
            Caption = 'Initialized';
        }
      
        field(11; "Line No."; Integer)
        {
           
        }
        field(12;Stage; Code[50])
        {
            TableRelation = "Recruitment Stage"."Recruitement Stage" where("Is Shortlisting" = const(true));
        }
        field(13;"Unsuccessful Reason"; Text[250])
        {
            Caption = 'Unsuccessful Reason';
  
        }
        field(14;"Shortlisted Candidates"; Integer)
        {
            Caption = 'Shortlisted Candidates';
            Editable = false;
            trigger OnLookup()
            begin
                
            end;
        }
        field(15;"Non Shortlisted Candidates"; Integer)
        {
            Caption = 'Non Shortlisted Candidates';
            Editable = false;
        }
        field(17;"Total Candidates"; Integer)
        {
            Caption = 'Total Candidates';
            Editable = false;
        }
        
        
    }

    keys
    {
        key(Key1; "Shortlist No.", "Stage Code")
        {
            Clustered = true;

        }
    }


    fieldgroups
    {
        fieldgroup(Brick;"Shortlist No.","Stage Code",Qualification,"Qualification Description",Level)
        {

        }
        fieldgroup(DropDown;"Shortlist No.","Stage Code",Qualification,"Qualification Description",Level,Completed,"Final Stage","Line No.",Stage,Initialized,"Unsuccessful Reason","Shortlisted Candidates","Non Shortlisted Candidates","Total Candidates")
        {

        }
    }
    trigger OnInsert()
    var
        ShortListingCriteria: Record "R. Shortlisting Criteria";
    begin
        ShortListingCriteria.Reset();
        ShortListingCriteria.SetRange("Shortlist No.", Rec."Shortlist No.");
        ShortListingCriteria.SetRange("Stage Code", Rec."Stage Code");
        if ShortListingCriteria.FindLast() then
            Rec."Line No." := ShortListingCriteria."Line No." + 1
        else
            Rec."Line No." := 1;
    end;

    trigger OnDelete()
    begin
        if Rec.Initialized then
            Error('You cannot delete a stage that has been initialized.');
        if Rec.Completed then
            Error('You cannot delete a stage that has been completed.');
    end;

    var
        QualificationsRec: Record Qualification;
}

