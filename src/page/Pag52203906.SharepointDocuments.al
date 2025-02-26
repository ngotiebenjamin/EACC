page 52203906 "Sharepoint Documents"
{
    ApplicationArea = All;
    Caption = 'Sharepoint Documents';
    PageType = List;
    SourceTable = "Sharepoint Documents";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document Type"; Rec."Document Type")
                {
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
                field("File Name"; Rec.Name)
                {
                    trigger OnDrillDown()
                    begin
                        Hyperlink(SharepointIntegration.PreviewItem(Rec."Site ID", Rec."Item ID", Rec.Name));
                    end;
                }
                field(ID; Rec.ID)
                {
                    Visible = false;
                    ToolTip = 'Specifies the value of the ID field.', Comment = '%';
                }
                field(createdDateTime; Rec.createdDateTime)
                {
                    Caption = 'Attached Date';
                    ApplicationArea = Basic;

                }
                field(Document; Document)
                {
                    Visible = false;
                    trigger OnDrillDown()
                    begin

                    end;
                }
                field("Attached By"; Rec."Attached By")
                {
                    Editable = false;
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
                    SharepointIntegration.DownloadFile(Rec."Site ID", Rec."Item ID", Rec.Name);
                end;
            }
            action(Preview)
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Hyperlink(SharepointIntegration.PreviewItem(Rec."Site ID", Rec."Item ID", Rec.Name));
                end;
            }
            action("Get Item")
            {
                ApplicationArea = All;
                trigger OnAction()
                var
                    FromFile: Text;
                    Stream: InStream;
                    DocumentType: Enum "Attachment Document Type";
                begin
                    SharepointIntegration.GetItem(Rec."Site ID", Rec."Item ID", Rec.Name);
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
