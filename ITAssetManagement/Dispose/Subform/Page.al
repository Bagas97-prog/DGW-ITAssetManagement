page 50518 "Disposed IT Asset Lines"
{
    Caption = 'Disposed IT Asset Lines';
    PageType = ListPart;
    MultipleNewLines = true;
    DelayedInsert = true;
    AutoSplitKey = true;
    UsageCategory = Administration;
    SourceTable = "Disposed IT Asset Lines";


    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Entry No"; Rec."Entry No")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Line No"; Rec."Line No")
                {
                    // Editable = false;
                    ApplicationArea = All;
                }
                field("BU Code"; Rec."BU Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Label IT"; Rec."Label IT")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    var
                        IAM: Record "IT Asset Management";
                        DisHead: Record "Disposed IT Asset";
                        DIA: Record "Disposed IT Asset Lines";
                    begin
                        // DisHead.Reset();
                        // DisHead.SetRange("Entry No.", Rec."Entry No");
                        // if DisHead.FindFirst() then begin
                        //     if DisHead."Bought by user" then begin
                        //         DIA.Reset();
                        //         DIA.SetRange("Entry No", Rec."Entry No");
                        //         if DIA.Count >= 1 then Error('User tidak bisa beli lebih dari 1 asset');
                        //     end;
                        // end;
                        DIA.Reset();
                        DIA.SetRange("Label IT", Rec."Label IT");
                        DIA.SetFilter("Entry No", '<>%1', Rec."Entry No");
                        if DIA.FindFirst() then Error('Asset ini sudah ada di Entry no. %1 line no. %2', DIA."Entry No", DIA."Line No");
                        DIA.Reset();
                        DIA.SetRange("Label IT", Rec."Label IT");
                        DIA.SetRange("Entry No", Rec."Entry No");
                        DIA.SetFilter("Line No", '<>%1', Rec."Line No");
                        if DIA.FindFirst() then Error('Asset ini sudah ada di line no. %1', DIA."Line No");
                        IAM.Reset();
                        IAM.SetRange("Label IT", Rec."Label IT");
                        if IAM.FindFirst() then begin
                            Rec."No Asset Accounting" := IAM."No Asset Accounting";
                            Rec."Asset Type" := IAM."Asset Type";
                            Rec.Brand := IAM.Brand;
                            Rec."Order No" := IAM."Order No";
                            Rec.Amount := IAM.Amount;
                            Rec.Condition := IAM.Condition;
                            Rec."Received Date" := IAM."Received Date";
                            Rec.Descriptions := IAM.Descriptions;
                            Rec."Serial Number" := IAM."Serial Number";
                            Rec.Processor := IAM.Processor;
                            Rec."Current User" := IAM."Current User";
                            Rec."Current Region" := IAM."Current Region";
                            Rec."Current Division" := IAM."Current Division";
                            Rec."Current Level" := IAM."Current Level";
                        end
                        else begin
                            Error('Tidak ada aset dengan Label IT %1', Rec."Label IT");
                        end;
                    end;
                }
                field("No Asset Accounting"; Rec."No Asset Accounting")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Asset Type"; Rec."Asset Type")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Brand; Rec.Brand)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Order No"; Rec."Order No")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Condition; Rec.Condition)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Received Date"; Rec."Received Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Descriptions; Rec.Descriptions)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Serial Number"; Rec."Serial Number")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Processor; Rec.Processor)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
            }
        }
    }
}