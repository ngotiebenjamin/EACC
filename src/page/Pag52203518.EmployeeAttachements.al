page 52203518 "Employee Attachements"
{
    Editable = true;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Attachements";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No"; Rec."Document No")
                {
                    Caption = 'Employee No';
                    Editable = false;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field(Name; Rec.Name)
                {
                    Applicationarea = all;
                }
                field("File path"; Rec."File path")
                {
                    Applicationarea = all;
                }
                field(Sent; Rec.Sent)
                {
                    Applicationarea = all;
                }
                field("Date Sent"; Rec."Date Sent")
                {
                    Applicationarea = all;
                }
                field(Comment; Rec.Comment)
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
                Visible = false;

                trigger OnAction()
                begin
                    Rec.TestField(Name);

                    if AttachementFilePaths.Get then begin
                        AttachementFilePaths.TestField("Employee Documents");
                        FilePath := AttachementFilePaths."Employee Documents";
                    end;

                    FileName := FilePath + ' ' + Rec.Name + ' ' + Rec."Document No" + '.pdf';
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
        AttachementFilePaths: Record "Attachement File Paths";
        FilePath: Text;
        FileName: Text;
        WantToUpload: Boolean;
}

