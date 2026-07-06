page 50513 "IT Asset Installed App"
{
    Caption = 'IT Asset Installed App';
    // PageType = List;
    PageType = ListPart;
    // ApplicationArea = All;
    MultipleNewLines = true;
    DelayedInsert = true;
    AutoSplitKey = true;
    // UsageCategory = Administration;
    SourceTable = "IT Asset Installed App";


    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Line No"; Rec."Line No")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("License Code"; Rec."License Code")
                {
                    ApplicationArea = All;
                }
                // field("App Name"; Rec."App Name")
                // {
                //     ApplicationArea = All;
                // }
                field(Remark; Rec.Remark)
                {
                    ApplicationArea = All;
                }
                // field(Applied; Rec.Applied)
                // {
                //     ApplicationArea = All;
                // }
            }
        }
    }
}