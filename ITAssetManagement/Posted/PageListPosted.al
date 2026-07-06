page 50514 "Posted IT Asset Managements"
{
    Caption = 'Posted IT Asset Managements';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "IT Asset Management";
    CardPageId = "Posted IT Asset Management";
    InsertAllowed = false;
    Editable = false;
    DeleteAllowed = false;
    SourceTableView = where(Status = filter(Posted | Dispossed));
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Label IT"; Rec."Label IT")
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
                field("Business Unit"; Rec."Business Unit")
                {
                    ApplicationArea = All;
                }
                field(Condition; Rec.Condition)
                {
                    ApplicationArea = All;
                }
                field("Current User"; Rec."Current User")
                {
                    ApplicationArea = All;
                }
                field("Current Region"; Rec."Current Region")
                {
                    ApplicationArea = All;
                }

                field("Current Division"; Rec."Current Division")
                {
                    ApplicationArea = All;
                }
                field("Current Level"; Rec."Current Level")
                {
                    Caption = 'Current Position';
                    ApplicationArea = All;
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                }
                field("No Asset Accounting"; Rec."No Asset Accounting")
                {
                    ApplicationArea = All;
                }
                field(Descriptions; Rec.Descriptions)
                {
                    ApplicationArea = All;
                }
                field("Serial Number"; Rec."Serial Number")
                {
                    ApplicationArea = All;
                }
                field(Processor; Rec.Processor)
                {
                    ApplicationArea = All;
                }
                field(KeepByIT; Rec.KeepByIT)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }

            }
        }
    }
    actions
    {
        area(Processing)
        {
            group(Reports)
            {

                action(ReportPerBu)
                {
                    Caption = 'Report Per BU';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Image = Report;

                    trigger OnAction()
                    var
                        Rep: Report "IT Asset Report Per BU";
                    begin
                        Rep.Run();
                    end;
                }
                action(ReportAll)
                {
                    Caption = 'Report All';
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Image = Report;

                    trigger OnAction()
                    var
                        Rep: Report "IT Asset Report";
                    begin
                        Rep.Run();
                    end;
                }
            }
        }
    }
}