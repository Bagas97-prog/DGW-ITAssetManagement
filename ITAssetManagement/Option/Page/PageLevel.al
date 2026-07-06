page 50504 "IAM User Level"
{
    Caption = 'IAM User Level';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "IAM User Level";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Level Code"; Rec."Level Code")
                {
                    ApplicationArea = All;
                }
                field("Level Name"; Rec."Level Name")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}