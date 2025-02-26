pageextension 52203435 "Workflow User Group Ext" extends "Workflow User Group"
{
    layout
    {
        addafter(Control5)
        {
            part(control6; "Workflow User Group Members ES")
            {
                SubPageLink = "Workflow User Group Code" = field(Code);
                ApplicationArea = all;
            }

        }
    }
}

