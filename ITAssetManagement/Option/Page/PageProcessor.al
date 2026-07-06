page 50505 "IAM Processor"
{
    Caption = 'IAM Processor';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "IAM Processor";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Processor Code"; Rec."Processor Code")
                {
                    ApplicationArea = All;
                }
                field("Processor"; Rec."Processor")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}