page 52203905 "Sharepoint Documents"
{
    ApplicationArea = All;
    Caption = 'Sharepoint Documents';
    PageType = List;
    SourceTable = "Document Attachment";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = Basic;
                    ToolTip = 'Specifies the value of the Document Type field.', Comment = '%';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = Basic;
                }
                field("Table ID"; Rec."Table ID")
                {
                    ApplicationArea = Basic;
                    Visible = false;
                    trigger OnDrillDown()
                    begin

                    end;
                }
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = Basic;
                }
                field(ID; Rec.ID)
                {
                    Visible = false;
                    ToolTip = 'Specifies the value of the ID field.', Comment = '%';
                }
                field(createdDateTime; Rec."Attached Date")
                {
                    Caption = 'Attached Date';
                    ApplicationArea = Basic;

                }
            }
        }
    }
    actions
    {
        area(Processing)
        {


            action("Upload a File")
            {
                ApplicationArea = All;
                trigger OnAction()
                var
                    FromFile: Text;
                    Stream: InStream;
                    DocumentType: Enum "Attachment Document Type";

                begin
                    SharepointIntegration.UploadFile(Rec."Document Type", Rec."No.", Rec);
                end;
            }
            action("Download File")
            {
                ApplicationArea = All;
                trigger OnAction()
                var
                    FromFile: Text;
                    Stream: InStream;
                    DocumentType: Enum "Attachment Document Type";
                begin
                    SharepointIntegration.DownloadFile(Rec."Site ID", Rec."Item ID", Rec."File Name");
                end;
            }


        }
    }
    var
        SharepointIntegration: Codeunit "Sharepoint Integration";
        FolderPath: Text;
        ConfirmMsg: Label 'Do you want to delete the selected item ?';
        Document: Text;
}
