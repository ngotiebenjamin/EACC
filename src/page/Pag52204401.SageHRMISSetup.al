page 52204401 "Sage HRMIS Setup"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Sage HRMIS Setup";
    Caption = 'Sage HRMIS Setup';
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Enable Integration"; Rec."Enable Integration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Enable integration with Sage HRMIS database';
                }
                field("Auto Send Payroll Data"; Rec."Auto Send Payroll Data")
                {
                    ApplicationArea = All;
                    ToolTip = 'Automatically send payroll data when posting payroll';
                }
            }
            group("Database Connection")
            {
                Caption = 'Database Connection';
                field("Database Server"; Rec."Database Server")
                {
                    ApplicationArea = All;
                    ToolTip = 'IP address or server name of the Sage HRMIS database server';
                }
                field("Database Name"; Rec."Database Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Name of the Sage HRMIS database';
                }
                field("Use Windows Authentication"; Rec."Use Windows Authentication")
                {
                    ApplicationArea = All;
                    ToolTip = 'Use Windows Authentication instead of SQL Server Authentication';
                }
                field("Database Username"; Rec."Database Username")
                {
                    ApplicationArea = All;
                    ToolTip = 'Username for SQL Server Authentication';
                    Enabled = not Rec."Use Windows Authentication";
                }
                field("Database Password"; Rec."Database Password")
                {
                    ApplicationArea = All;
                    ToolTip = 'Password for SQL Server Authentication';
                    Enabled = not Rec."Use Windows Authentication";
                }
                field("Connection Timeout"; Rec."Connection Timeout")
                {
                    ApplicationArea = All;
                    ToolTip = 'Connection timeout in seconds';
                }
            }
            group("Connection Info")
            {
                Caption = 'Connection Info';
                field("Last Connection Test"; Rec."Last Connection Test")
                {
                    ApplicationArea = All;
                    ToolTip = 'Date and time of last connection test';
                }
                field("Connection Status"; Rec."Connection Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Status of last connection attempt';
                    Style = Favorable;
                    StyleExpr = ConnectionStatusStyle;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Test Connection")
            {
                ApplicationArea = All;
                Caption = 'Test Connection';
                ToolTip = 'Test the connection to Sage HRMIS database';
                Image = TestDatabase;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SageConnector: Codeunit "Sage HRMIS Connector";
                begin
                    SageConnector.TestConnection();
                    CurrPage.Update();
                    SetConnectionStatusStyle();
                end;
            }
            action("Create Integration Table")
            {
                ApplicationArea = All;
                Caption = 'Create Integration Table';
                ToolTip = 'Create the PayrollIntegration table in Sage HRMIS database';
                Image = Database;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SageConnector: Codeunit "Sage HRMIS Connector";
                begin
                    if SageConnector.CreateIntegrationTable() then
                        Message('Integration table created successfully.')
                    else
                        Error('Failed to create integration table. Please check your connection settings.');
                end;
            }
            action("Send Test Data")
            {
                ApplicationArea = All;
                Caption = 'Send Test Data';
                ToolTip = 'Send test payroll data to verify the integration';
                Image = TestReport;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SageConnector: Codeunit "Sage HRMIS Connector";
                begin
                    if SageConnector.SendTestData() then
                        Message('Test data sent successfully.')
                    else
                        Error('Failed to send test data. Please check your connection and table setup.');
                end;
            }
        }
    }

    var
        ConnectionStatusStyle: Text;

    trigger OnAfterGetRecord()
    begin
        SetConnectionStatusStyle();
    end;

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.FindFirst() then begin
            Rec.Init();
            Rec."Primary Key" := '';
            Rec."Database Server" := '172.16.1.230';
            Rec."Database Name" := 'SAGEHRMIS';
            Rec."Connection Timeout" := 30;
            Rec.Insert();
        end;
        SetConnectionStatusStyle();
    end;

    local procedure SetConnectionStatusStyle()
    begin
        if Rec."Connection Status".Contains('successful') or Rec."Connection Status".Contains('Connected') then
            ConnectionStatusStyle := 'Favorable'
        else if Rec."Connection Status".Contains('failed') or Rec."Connection Status".Contains('Connection failed') then
            ConnectionStatusStyle := 'Unfavorable'
        else
            ConnectionStatusStyle := 'Standard';
    end;
}
