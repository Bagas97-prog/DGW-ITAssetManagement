page 50516 "Disposed IT Assets"
{
    Caption = 'Disposed IT Assets';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Disposed IT Asset";
    CardPageId = "Disposed IT Asset";
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Dispose No."; Rec."Dispose No.")
                {
                    ApplicationArea = All;
                }

                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Business Unit"; Rec."Business Unit")
                {
                    ApplicationArea = All;
                }
                field("Dispose Date"; Rec."Dispose Date")
                {
                    ApplicationArea = All;
                }
                field(Descriptions; Rec.Descriptions)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Bought by user"; Rec."Bought by user")
                {
                    Caption = 'Di beli user';
                    ApplicationArea = All;
                }

            }
        }
    }
}