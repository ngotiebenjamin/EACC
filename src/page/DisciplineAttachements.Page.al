page 52203504 "Discipline Attachements"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Disciplinary Attachements";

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
                    Rec.TestField(Name);

                    if AttachementFilePaths.Get then begin
                        AttachementFilePaths.TestField("Disciplinary Cases");
                        FilePath := AttachementFilePaths."Disciplinary Cases";
                    end;

                    FileName := FilePath + Rec.Name + ' ' + Rec."Document No" + '.pdf';
                    ////WantToUpload := Upload('Attach File', 'C:\', 'PDF Files (*.pdf)|*.pdf', 'Select a file', FileName);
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
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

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

