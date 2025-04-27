table 52203725 "Training Plan"
{

    fields
    {
        field(1; "Plan No."; Code[20])
        {
            
            Editable = false;
        }
        field(2; "Calender Code"; Code[50])
        {
            
            Editable = false;
            TableRelation = "Training Calender"."Calender Code";

            trigger OnValidate()
            begin

                if TrainingCalender.Get("Calender Code") then begin
                    "Calender End Date" := TrainingCalender."End Date";
                    "Calender Start Date" := TrainingCalender."Start Date";
                end;
            end;
        }
        field(3; "Calender Start Date"; Date)
        {
            
            Editable = false;
        }
        field(4; "Calender End Date"; Date)
        {
            
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = FILTER(1));
        }
        field(5; "Training Period"; DateFormula)
        {
            
        }
        field(6; Status; Option)
        {
            
            Editable = false;
            OptionCaption = 'Open,Closed';
            OptionMembers = Open,Closed;
        }
        field(7; "No. Series"; Code[20])
        {
            
        }
        field(8; "Created By"; Code[70])
        {
            
        }
        field(9; "Created On"; Date)
        {
            
        }
        field(10; "Training Objective"; Text[200])
        {
            
        }
        field(11; "Total Cost"; Decimal)
        {
            Editable = false;
           FieldClass = FlowField;
           CalcFormula = sum("Training Plan Cost".Amount where("Training Calender" = field("Calender Code")));
        }
        field(12;"Approval Status"; Option)
        {
            Editable = false;
            OptionCaption = ',HR,CEO';
            OptionMembers = " ",HR,CEO;
        }
        field(13;Approver; Code[20])
        {
            Editable = false;
       
        }
       
    }

    keys
    {
        key(Key1; "Calender Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin

        // if "Plan No." = '' then begin
        //     HumanResourcesSetup.Get;
        //     HumanResourcesSetup.TestField("Training Plan Nos");
        //     "Plan No." := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Training Plan Nos", Today, true);
        // end;

        TrainingCalender.Reset();
        TrainingCalender.SetRange(Closed, false);
        TrainingCalender.SetRange("Current Period", true);
        if TrainingCalender.FindFirst() then begin
            Validate("Calender Code", TrainingCalender."Calender Code");
            Rec."Plan No." := Rec."Calender Code";
        end
        else
            Error('No training calender of description [%1] was found', TrainingCalender.GetFilters);

        "Created By" := UserId;
        "Created On" := Today;
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        TrainingNeed: Record "Training Need";
        Vendor: Record Vendor;
        TrainingCalender: Record "Training Calender";
}

