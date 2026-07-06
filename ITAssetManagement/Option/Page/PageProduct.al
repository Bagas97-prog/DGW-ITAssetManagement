page 50506 "IAM Product Brand"
{
    Caption = 'IAM Product Brand';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "IAM Product Brand";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Brand Code"; Rec."Brand Code")
                {
                    ApplicationArea = All;
                }
                field("Brand Name"; Rec."Brand Name")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}