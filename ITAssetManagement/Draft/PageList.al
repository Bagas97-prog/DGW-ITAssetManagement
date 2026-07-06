page 50509 "IT Asset Managements"
{
    Caption = 'IT Asset Managements';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "IT Asset Management";
    CardPageId = "IT Asset Management";
    Editable = false;
    SourceTableView = where(Status = filter(Draft));
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Business Unit"; Rec."Business Unit")
                {
                    ApplicationArea = All;
                }
                field(Division; Rec.Division)
                {
                    ApplicationArea = All;
                }
                field("Asset Type"; Rec."Asset Type")
                {
                    ApplicationArea = All;
                }
                field("Received Date"; Rec."Received Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}