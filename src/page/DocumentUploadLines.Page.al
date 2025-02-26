page 52203505 "Document Upload Lines"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Document Upload Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Name"; Rec."Document Name")
                {
                    Applicationarea = all;
                }
                field("File Path"; Rec."File Path")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Attach)
            {
                Image = Attach;
                ApplicationArea = all;

                trigger OnAction()
                begin
                    Rec.TestField("Document Name");

                    if AttachementFilePaths.Get then begin
                        AttachementFilePaths.TestField("Employee Documents");
                        FilePath := AttachementFilePaths."Employee Documents";
                    end;

                    FileName := FilePath + ' ' + Rec."Document Name" + ' ' + Rec.No + '.pdf';
                    ////WantToUpload := Upload('Attach File', 'C:\', 'PDF Files (*.pdf)|*.pdf', 'Select a file', FileName);
                    if WantToUpload then begin
                        Rec."File Path" := FileName;
                        Rec.Modify(true);
                        Message('Attachement Successfully Uploaded');
                    end;
                end;
            }
            action(View)
            {
                Image = View;
                ApplicationArea = all;

                trigger OnAction()
                begin
                    if Rec."File Path" <> '' then
                        HyperLink(Rec."File Path");

                end;
            }
        }
    }

    var
        AttachementFilePaths: Record "Attachement File Paths";
        FilePath: Text;
        FileName: Text;
        WantToUpload: Boolean;
}

