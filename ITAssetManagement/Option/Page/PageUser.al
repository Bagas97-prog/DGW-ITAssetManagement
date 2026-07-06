page 50508 "IAM User"
{
    Caption = 'IAM User';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "IAM User";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("User Code"; Rec."User Code")
                {
                    ApplicationArea = All;
                }
                field("User Name"; Rec."User Name")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}