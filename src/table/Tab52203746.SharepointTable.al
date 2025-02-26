table 52203746 "Sharepoint Documents"
{
    Caption = 'Sharepoint Documents';
    


    fields
    {
        field(1; ID;Text[250])
        {
            Caption = 'ID';
            Editable = false;
        }
        field(2; "Table ID"; Integer)
        {
            Caption = 'Table ID';
            NotBlank = true;
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Table));
        }
        field(3; "No."; Code[20])
        {
            Caption = 'No.';
            NotBlank = true;
        }
        field(4; createdDateTime; DateTime)
        {
            Caption = 'Attached Date';
        }
        field(5; Name; Text[250])
        {
            Caption = 'Attachment';
            NotBlank = true;

            trigger OnValidate()
            var
                DocumentAttachmentMgmt: Codeunit "Document Attachment Mgmt";
            begin
                if Name = '' then
                    Error(EmptyFileNameErr);

                if DocumentAttachmentMgmt.IsDuplicateFile(
                    "Table ID", "No.", "Document Type", "Line No.", Name, mimeType)
                then
                    Error(DuplicateErr);
            end;
        }
        field(6; "File Type"; Enum "Document Attachment File Type")
        {
            Caption = 'File Type';
        }
        field(7; mimeType; Text[30])
        {
            Caption = 'File Extension';

            trigger OnValidate()
            begin
                case LowerCase(mimeType) of
                    'jpg', 'jpeg', 'bmp', 'png', 'tiff', 'tif', 'gif':
                        "File Type" := "File Type"::Image;
                    'pdf':
                        "File Type" := "File Type"::PDF;
                    'docx', 'doc':
                        "File Type" := "File Type"::Word;
                    'xlsx', 'xls':
                        "File Type" := "File Type"::Excel;
                    'pptx', 'ppt':
                        "File Type" := "File Type"::PowerPoint;
                    'msg':
                        "File Type" := "File Type"::Email;
                    'xml':
                        "File Type" := "File Type"::XML;
                    else
                        "File Type" := "File Type"::Other;
                end;
            end;
        }
     
     field(8; "Site ID"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Folder ID"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Item ID"; Text[250])
        {
            
        }


        field(11; "Document Type"; Enum "Attachment Document Type")
        {
            Caption = 'Document Type';
        }
        field(12; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(13; Size;Decimal)
        {
            
        }
        field(14; IsFile; Boolean)
        {
            
        }
        field(15; webUrl; Text[2048])
        {
            
        }
        field(16; "Attached By"; Code[50])
        {
            TableRelation = "User Setup"."User ID";
        }


    }

    keys
    {
        key(Key1; "Table ID", "No.", "Document Type", "Line No.")
        {
            Clustered = true;
        }
        
    }

    fieldgroups
    {
        fieldgroup(Brick; "No.", Name, mimeType, "File Type")
        {
        }
    }
    trigger OnInsert()
    var
    SharepointDocuments: Record "Sharepoint Documents";
    begin
        SharepointDocuments.Reset();
        SharepointDocuments.SetRange("Document Type",Rec."Document Type");
        if SharepointDocuments.FindLast() then
        Rec."Line No." := SharepointDocuments."Line No." +1
        else
        Rec."Line No." :=1;
    end;
    var
        FileManagement: Codeunit "File Management";
        IncomingFileName: Text;
        NoDocumentAttachedErr: Label 'Please attach a document first.';
        EmptyFileNameErr: Label 'Please choose a file to attach.';
        NoContentErr: Label 'The selected file has no content. Please choose another file.';
        DuplicateErr: Label 'This file is already attached to the document. Please choose another file.';
    
}
