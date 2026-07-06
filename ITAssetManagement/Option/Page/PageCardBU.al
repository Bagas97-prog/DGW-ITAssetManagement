page 50502 "IAM Business Unit Card"
{
    Caption = 'IAM Business Unit Card';
    PageType = Card;
    UsageCategory = Administration;
    SourceTable = "IAM Business Unit";

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field("BU Code"; Rec."BU Code")
                {
                    ApplicationArea = All;
                }
                field("Business Unit"; Rec."Business Unit")
                {
                    ApplicationArea = All;
                }
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the picture that has been set up for the company, such as a company logo.';

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
            }
        }
    }
}