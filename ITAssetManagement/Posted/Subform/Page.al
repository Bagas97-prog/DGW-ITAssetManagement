page 50511 "IT Asset Management Subform"
{
    Caption = 'IT Asset Management Subform';
    PageType = ListPart;
    MultipleNewLines = true;
    DelayedInsert = true;
    AutoSplitKey = true;
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Administration;
    SourceTable = "IT Asset Management Subform";


    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("IT Label"; Rec."IT Label")
                {
                    ApplicationArea = All;
                }
                field("Line No"; Rec."Line No")
                {
                    ApplicationArea = All;
                }
                field("User Name"; Rec."User Name")
                {
                    ApplicationArea = All;
                }
                field(Division; Rec.Division)
                {
                    ApplicationArea = All;
                }
                field(Region; Rec.Region)
                {
                    ApplicationArea = All;
                }
                field("Tanggal Penyerahan"; Rec."Tanggal Penyerahan")
                {
                    ApplicationArea = All;
                }
                field("Tanggal Pengembalian"; Rec."Tanggal Pengembalian")
                {
                    ApplicationArea = All;
                }
                field("Alasan Pengembalian"; Rec."Alasan Pengembalian")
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
            action(SerahTerima)
            {
                Caption = 'Serah Terima';
                ApplicationArea = All;
                Image = Form;

                trigger OnAction()
                var
                    IAMS: Record "IT Asset Management Subform";
                begin
                    IAMS.SetRange("IT Label", Rec."IT Label");
                    IAMS.SetRange("Entry No", Rec."Entry No");
                    IAMS.SetFilter("Tanggal Pengembalian", '=%1', 0D);
                    if IAMS.FindFirst() then Page.Run(Page::"IT Asset Management Card Part", IAMS);
                end;
            }
            action(Print1)
            {
                Caption = 'Print BAST';
                ApplicationArea = All;
                Image = Print;
                trigger OnAction()
                var
                    IAMS: Record "IT Asset Management Subform";
                begin
                    IAMS.Reset();
                    IAMS.SetRange("Entry No", Rec."Entry No");
                    IAMS.SetRange("IT Label", Rec."IT Label");
                    IAMS.SetRange("Line No", Rec."Line No");
                    if IAMS.FindFirst() then
                        Report.Run(50500, true, true, IAMS);
                end;
            }
        }
    }
}