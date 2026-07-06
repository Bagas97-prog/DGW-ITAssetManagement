page 50519 "IAM License"
{
    Caption = 'IAM License';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "IAM License";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("License Code"; Rec."License Code")
                {
                    ApplicationArea = All;
                }
                field("Expired Date"; Rec."Expired Date")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Installed Quantity"; Rec."Installed Quantity")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}