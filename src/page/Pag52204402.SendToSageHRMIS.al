// page 52204017 "Send to Sage HRMIS"
// {
//     PageType = Card;
//     ApplicationArea = All;
//     UsageCategory = Tasks;
//     Caption = 'Send Payroll to Sage HRMIS';

//     layout
//     {
//         area(Content)
//         {
//             group(General)
//             {
//                 Caption = 'Send Payroll Data to Sage HRMIS';
//                 field(PayrollPeriod; PayrollPeriod)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Payroll Period';
//                     ToolTip = 'Select the payroll period to send to Sage HRMIS';
//                 }
//                 field(Identifier; Identifier)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Identifier';
//                     ToolTip = 'Identifier for the payroll batch (auto-generated)';
//                     Editable = false;
//                 }
//                 field(RecordCount; RecordCount)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Records to Send';
//                     ToolTip = 'Number of payroll records that will be sent';
//                     Editable = false;
//                 }
//                 field(SageRecordCount; SageRecordCount)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Records in Sage HRMIS';
//                     ToolTip = 'Number of records currently in Sage HRMIS for this identifier';
//                     Editable = false;
//                 }
//             }
//             group("Connection Status")
//             {
//                 Caption = 'Connection Status';
//                 field(ConnectionStatus; ConnectionStatus)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Status';
//                     ToolTip = 'Current connection status';
//                     Editable = false;
//                     Style = Strong;
//                     StyleExpr = ConnectionStatusStyle;
//                 }
//             }
//         }
//     }

//     actions
//     {
//         area(Processing)
//         {
//             action("Test Connection")
//             {
//                 ApplicationArea = All;
//                 Caption = 'Test Connection';
//                 ToolTip = 'Test connection to Sage HRMIS database';
//                 Image = TestDatabase;
//                 Promoted = true;
//                 PromotedCategory = Process;

//                 trigger OnAction()
//                 var
//                     SageConnector: Codeunit "Sage HRMIS Connector";
//                 begin
//                     if SageConnector.TestConnection() then begin
//                         ConnectionStatus := 'Connection successful';
//                         ConnectionStatusStyle := 'Favorable';
//                     end else begin
//                         ConnectionStatus := 'Connection failed';
//                         ConnectionStatusStyle := 'Unfavorable';
//                     end;
//                     CurrPage.Update();
//                 end;
//             }
//             action("Refresh Counts")
//             {
//                 ApplicationArea = All;
//                 Caption = 'Refresh Counts';
//                 ToolTip = 'Refresh record counts';
//                 Image = Refresh;
//                 Promoted = true;
//                 PromotedCategory = Process;

//                 trigger OnAction()
//                 begin
//                     UpdateCounts();
//                     CurrPage.Update();
//                 end;
//             }
//             action("Send to Sage")
//             {
//                 ApplicationArea = All;
//                 Caption = 'Send to Sage HRMIS';
//                 ToolTip = 'Send payroll data to Sage HRMIS database';
//                 Image = SendTo;
//                 Promoted = true;
//                 PromotedCategory = Process;
//                 PromotedIsBig = true;

//                 trigger OnAction()
//                 var
//                     SageConnector: Codeunit "Sage HRMIS Connector";
//                     ConfirmManagement: Codeunit "Confirm Management";
//                     PostPayroll: Codeunit "Post Payroll";
//                 begin
//                     PostPayroll.PostPayroll(PayrollPeriod, PayrollPeriod);
//                 end;
//             }
//             action("Open Setup")
//             {
//                 ApplicationArea = All;
//                 Caption = 'Open Sage HRMIS Setup';
//                 ToolTip = 'Open Sage HRMIS setup page';
//                 Image = Setup;
//                 Promoted = true;
//                 PromotedCategory = Process;

//                 trigger OnAction()
//                 var
//                     SageSetup: Record "Sage HRMIS Setup";
//                     SageSetupPage: Page "Sage HRMIS Setup";
//                 begin
//                     SageSetupPage.Run();
//                     UpdateCounts();
//                     CurrPage.Update();
//                 end;
//             }
//             action(UpdataeDate)
//             {
//                 trigger OnAction()
//                 begin

//                 end;
//             }
//         }
//     }

//     var
//         PayrollPeriod: Date;
//         Identifier: Code[50];
//         RecordCount: Integer;
//         SageRecordCount: Integer;
//         ConnectionStatus: Text;
//         ConnectionStatusStyle: Text;

//     trigger OnOpenPage()
//     begin
//         PayrollPeriod := CalcDate('<-CM>', Today); // Default to current month
//         UpdateIdentifier();
//         UpdateCounts();
//         ConnectionStatus := 'Not tested';
//         ConnectionStatusStyle := 'Standard';
//     end;

//     trigger OnAfterGetCurrRecord()
//     begin
//         UpdateIdentifier();
//         UpdateCounts();
//     end;

//     local procedure UpdateIdentifier()
//     begin
//         if PayrollPeriod <> 0D then
//             Identifier := Format(Date2DMY(PayrollPeriod, 3)) + '-' + Format(Date2DMY(PayrollPeriod, 2))
//         else
//             Identifier := '';
//     end;

//     local procedure UpdateCounts()
//     var
//         PayrollDetails: Record "Payroll Details";
//         SageConnector: Codeunit "Sage HRMIS Connector";
//     begin
//         // Count records in Business Central
//         RecordCount := 0;
//         if Identifier <> '' then begin
//             PayrollDetails.Reset();
//             PayrollDetails.SetRange(IDENTIFIER, Identifier);
//             RecordCount := PayrollDetails.Count();
//         end;

//         // Count records in Sage HRMIS
//         SageRecordCount := 0;
//         if Identifier <> '' then
//             SageRecordCount := SageConnector.GetPayrollDataCount(Identifier);
//     end;
// }
