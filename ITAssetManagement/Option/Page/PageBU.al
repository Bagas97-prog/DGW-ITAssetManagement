page 50501 "IAM Business Unit"
{
    Caption = 'IAM Business Unit';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "IAM Business Unit";
    CardPageId = "IAM Business Unit Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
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