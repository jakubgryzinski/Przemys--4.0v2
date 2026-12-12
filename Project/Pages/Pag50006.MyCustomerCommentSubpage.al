page 50006 "My Customer Comment Subpage"
{
    Caption = 'My Customer Comment Subpage', Comment = 'pl-PL=Komentarze mojego nabywcy';
    PageType = ListPart;
    SourceTable = "My Customer Comment";
    DelayedInsert = true;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Comments)
            {
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
