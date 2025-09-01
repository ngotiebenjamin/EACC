report 52203643 "Organizational Chart"
{ 
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Organizational Chart.rdl';
    
    dataset
    {
        dataitem(Employee;Employee)
        {
            column(No_;"No."){}
            column(FullName;FullName){}
            column(Global_Dimension_1_Code;"Global Dimension 1 Code"){}
            column(Global_Dimension_2_Code;"Global Dimension 2 Code"){}
            column(Global_Dimension_3_Code;"Global Dimension 3 Code"){}
        }
    }
    
    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                // group(GroupName)
                // {
                //     field(Name; SourceExpression)
                //     {
                        
                //     }
                // }
            }
        }
    
        actions
        {
            area(processing)
            {
                action(LayoutName)
                {
                    
                }
            }
        }
    }
    
    // rendering
    // {
    //     layout(LayoutName)
    //     {
    //         Type = Excel;
    //         LayoutFile = 'mySpreadsheet.xlsx';
    //     }
    // }
    
    var
        myInt: Integer;
}