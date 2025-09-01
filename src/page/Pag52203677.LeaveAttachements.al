page 52203677 "Leave Attachements"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = Attachements;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No"; Rec."Document No")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = all;
                }
                field("File path"; Rec."File path")
                {
                    ApplicationArea = all;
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
                    Rec.TestField(Name);

                    if AttachementFilePaths.Get then begin
                        AttachementFilePaths.TestField("Leave Attachement File Paths");
                        FilePath := AttachementFilePaths."Leave Attachement File Paths";
                    end;

                    FileName := FilePath + Rec.Name + ' ' + Rec."Document No" + '.pdf';
                    //WantToUpload := Upload('Attach File', 'C:\', 'PDF Files (*.pdf)|*.pdf', 'Select a file', FileName);
                    if WantToUpload then begin
                        Rec."File path" := FileName;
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
                    if Rec."File path" <> '' then
                        HyperLink(Rec."File path");

                end;
            }
        }
    }

    var
        FileName: Text;
        WantToUpload: Boolean;
        FilePath: Text;
        ErrorMessage: Text;
        AttachementFilePaths: Record "Attachement File Paths";
}

