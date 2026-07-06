page 50517 "Disposed IT Asset"
{
    Caption = 'Disposed IT Asset';
    PageType = Card;
    UsageCategory = Administration;
    SourceTable = "Disposed IT Asset";
    DataCaptionExpression = Rec."Dispose No.";
    layout
    {
        area(Content)
        {
            group("General")
            {
                Editable = Rec.Status <> Rec.Status::Posted;
                field("Dispose No."; Rec."Dispose No.")
                {
                    ApplicationArea = All;
                    Editable = false;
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
                    MultiLine = true;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Bought by user"; Rec."Bought by user")
                {
                    Caption = 'Di beli user';
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        DIA: Record "Disposed IT Asset Lines";
                    begin
                        if Rec."Bought by user" then begin
                            DIA.Reset();
                            DIA.SetRange("Entry No", Rec."Entry No.");
                            if DIA.Count > 1 then Error('User tidak bisa beli lebih dari 1 asset');
                        end;
                        isBoughtByUser := Rec."Bought by user";
                        CurrPage.Update();
                    end;
                }
                field("Nama Karyawan"; Rec."Nama Karyawan")
                {
                    ApplicationArea = All;
                    Editable = isBoughtByUser;
                }
                field(Jabatan; Rec.Jabatan)
                {
                    ApplicationArea = All;
                    Editable = isBoughtByUser;
                }
                field(Divisi; Rec.Divisi)
                {
                    ApplicationArea = All;
                    Editable = isBoughtByUser;
                }

                field("Bought Price"; Rec."Bought Price")
                {
                    ApplicationArea = All;
                    Editable = isBoughtByUser;
                }
                field("Payment Date"; Rec."Payment Date")
                {
                    ApplicationArea = All;
                    Editable = isBoughtByUser;
                }
            }
            part(Lines; "Disposed IT Asset Lines")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "Entry No" = field("Entry No."), "BU Code" = field("Business Unit");
                UpdatePropagation = Both;
                Editable = Rec.Status <> Rec.Status::Posted;
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(Post)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Post;
                trigger OnAction()
                var
                    Lines: Record "Disposed IT Asset Lines";
                    ITAsset: Record "IT Asset Management";
                begin
                    if Rec."Bought by user" = true then begin
                        if Rec."Bought Price" = 0 then Error('Pembelian oleh user, harga beli tidak boleh kosong!');
                        if Rec."Payment Date" = 0D then Error('Pembelian oleh user, tanggal bayar tidak boleh kosong!');
                    end;
                    if Rec.Status <> Rec.Status::Posted then begin
                        Lines.Reset();
                        Lines.SetRange("Entry No", Rec."Entry No.");
                        if Lines.FindSet(true) then begin
                            repeat
                                ITAsset.Reset();
                                ITAsset.SetRange(Status, ITAsset.Status::Posted);
                                ITAsset.SetRange("Label IT", Lines."Label IT");
                                if ITAsset.FindFirst() then begin
                                    ITAsset.Status := ITAsset.Status::Dispossed;
                                    ITAsset.Modify();
                                end;
                            until Lines.Next() = 0;
                            Message('Asset Berhasil di dispose');
                            Rec.Status := Rec.Status::Posted;
                            Rec."Dispose No." := 'DIS-IT/' +
                                            Format(Rec."Dispose Date", 0, '<Month,2>-<Year,2>') + '/' +
                                            Format(Rec."Entry No.");
                            CurrPage.Update();
                        end else
                            Error('There is nothing to post');
                    end else
                        Error('This document already disposed!');
                end;
            }
            action(Print1)
            {
                Caption = 'Print Dispose';
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                Image = Print;
                trigger OnAction()
                var
                    Dispos: Record "Disposed IT Asset";
                begin
                    if Rec."Bought by user" then Error('Aset ini di beli user, tidak bisa print dispose!');
                    if Rec.Status = Rec.Status::Posted then begin
                        Dispos.Reset();
                        Dispos.SetRange("Entry No.", Rec."Entry No.");
                        if Dispos.FindFirst() then Report.Run(50502, true, true, Dispos);
                    end else
                        Error('Status masih draft');
                end;
            }
            action(Print2)
            {
                Caption = 'Print Bought By User';
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                Image = Print;
                trigger OnAction()
                var
                    Dispos: Record "Disposed IT Asset";
                begin
                    if Rec."Bought by user" = false then Error('Aset ini di dispose, tidak bisa print bought by user!');
                    if Rec.Status = Rec.Status::Posted then begin
                        Dispos.Reset();
                        Dispos.SetRange("Entry No.", Rec."Entry No.");
                        if Dispos.FindFirst() then Report.Run(50501, true, true, Dispos);
                    end else
                        Error('Status masih draft');
                end;
            }
        }
    }

    var
        isBoughtByUser: Boolean;

    trigger OnOpenPage()
    begin
        isBoughtByUser := Rec."Bought by user";
    end;
}