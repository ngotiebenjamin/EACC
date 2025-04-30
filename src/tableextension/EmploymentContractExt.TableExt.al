tableextension 52203431 "Employment Contract Ext" extends "Employment Contract"
{
    fields
    {
        // Add changes to table fields here
        field(50004; "Notice Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(50005; "Contract Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Long Term,Short Term';
            OptionMembers = "Long Term","Short Term";

            trigger OnValidate()
            begin
                if "Contract Type" in ["Contract Type"::"Long Term"] then begin
                    Medical := true;
                    "Leave Allowance" := true;
                    Gratuity := true;
                end;

                if "Contract Type" in ["Contract Type"::"Short Term"] then begin
                    Medical := false;
                    "Leave Allowance" := false;
                    Gratuity := false;
                end;
            end;
        }
        field(50006; "Contract Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(50007; "Leave Allowance"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(50008; Gratuity; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(50009; Medical; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(50010; "Probation period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(50011;"Half Way Gratuity"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }
}

