page 50507 "IAM Region"
{
    Caption = 'IAM Region';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "IAM Region";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Region Code"; Rec."Region Code")
                {
                    ApplicationArea = All;
                }
                field("Region Name"; Rec."Region Name")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}