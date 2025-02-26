report 52203521 "Medical Dependants Sheet"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    ProcessingOnly = true;

    dataset
    {
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(Location; Location)
                {
                    TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(5));
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        CreateExcellFile.FnGetActiveEmployeesCoveredMedically(Location);
        CreateExcellFile.FnCreateBookExcelFile('Medical Scheme Members as at ' + Format(Today), 'Medical Scheme Members as at ' + Format(Today));
      
    end;

    var
        CreateExcellFile: Codeunit "Create Excell File";
        Location: Code[50];
}

