page 52203597 "Hr Jobs Attachements"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Hr Jobs Attachements";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No"; Rec."Document No")
                {
                    Visible = false;
                }
                field(Name; Rec.Name)
                {
                    Applicationarea = all;
                }
                field("File path"; Rec."File path")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Attach)
            {
                Image = Attach;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    rec.TestField(Name);

                    if AttachementFilePaths.Get then begin
                        AttachementFilePaths.TestField("Hr Jobs Attachement");
                        FilePath := AttachementFilePaths."Hr Jobs Attachement";
                    end;

                    FileName := FilePath + rec.Name + ' ' + rec."Document No" + '.pdf';
                    ////WantToUpload := Upload('Attach File', 'C:\', 'PDF Files (*.pdf)|*.pdf', 'Select a file', FileName);
                    if WantToUpload then begin
                        rec."File path" := FileName;
                        rec.Modify(true);
                        Message('Attachement Successfully Uploaded');
                    end;
                end;
            }
            action(View)
            {
                Image = View;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if rec."File path" <> '' then
                        HyperLink(rec."File path");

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

