page 50503 "IAM Division"
{
    Caption = 'IAM Division';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "IAM Division";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Division Code"; Rec."Division Code")
                {
                    ApplicationArea = All;
                }
                field("Division"; Rec."Division")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}