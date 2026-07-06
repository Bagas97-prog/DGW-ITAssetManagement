page 50510 "IT Asset Management"
{
    Caption = 'IT Asset Management';
    PageType = Card;
    UsageCategory = Administration;
    SourceTable = "IT Asset Management";
    DataCaptionExpression = Judul;
    layout
    {
        area(Content)
        {
            group("General")
            {
                field("Business Unit"; Rec."Business Unit")
                {
                    ApplicationArea = All;
                }
                field(Division; Rec.Division)
                {
                    ApplicationArea = All;
                }
                field(Level; Rec.Level)
                {
                    ApplicationArea = All;
                }

                field(Region; Rec.Region)
                {
                    ApplicationArea = All;
                }
                field("Asset Type"; Rec."Asset Type")
                {
                    ApplicationArea = All;
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                }
                field(Processor; Rec.Processor)
                {
                    ApplicationArea = All;
                }
                field("No Asset Accounting"; Rec."No Asset Accounting")
                {
                    ApplicationArea = All;
                }
                field(Requester; Rec.Requester)
                {
                    ApplicationArea = All;
                }
                field("Order No"; Rec."Order No")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Received Date"; Rec."Received Date")
                {
                    ApplicationArea = All;
                }
                field("Serial Number"; Rec."Serial Number")
                {
                    ApplicationArea = All;
                }
                field(Descriptions; Rec.Descriptions)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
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
                    IAM: Record "IT Asset Management";
                    RunNo: Integer;
                    DateStr: Text[10];
                    StrRunNo: Text[6];
                    DateFrom, DateTo : Date;
                begin
                    if Check() then begin
                        Rec.Status := Rec.Status::Posted;
                        DateStr := ConvertDate(Rec."Received Date");
                        DateFrom := DMY2DATE(1, DATE2DMY(Rec."Received Date", 2), DATE2DMY(Rec."Received Date", 3));
                        DateTo := CALCDATE('<+1M>-1D', DateFrom);
                        IAM.Reset();
                        IAM.SetFilter(Status, '%1|%2', IAM.Status::Posted, IAM.Status::Dispossed);
                        IAM.SetRange("Received Date", DateFrom, DateTo);
                        IAM.SetCurrentKey("Used RunNo");
                        IAM.Ascending(false);
                        if IAM.FindFirst() then
                            RunNo := IAM."Used RunNo" + 1
                        else
                            RunNo := 1;
                        Rec."Used RunNo" := RunNo;
                        StrRunNo := PadStr('', 4 - StrLen(Format(RunNo)), '0') + Format(RunNo);
                        Rec."Label IT" := Rec."Asset Type" + '-' + Rec."Business Unit" + '/' + DateStr + '/' + StrRunNo;
                        Rec."Current User" := Rec.Requester;
                        Rec."Current Region" := Rec.Region;
                        Rec."Current Division" := Rec.Division;
                        Rec.Level := Rec.Level;
                        Rec.Modify();
                        InsertLine(Rec);
                        if Confirm('Asset berhasil di posting, apakah mau di lihat?') then begin
                            IAM.Reset();
                            IAM.Get(Rec."Entry No.");
                            Page.Run(Page::"Posted IT Asset Management", IAM);
                            CurrPage.Close();
                        end else
                            CurrPage.Close();
                    end
                    else
                        Error('Data asset belum lengkap!');
                end;
            }
        }
    }
    var
        Judul: Text[50];

    trigger OnOpenPage()
    begin
        Judul := '';
        if Rec."Label IT" = '' then Judul := 'Draft' Else Judul := Rec."Label IT";
    end;

    local procedure ConvertDate(ReceiptDate: Date): Text[5]
    var
        MonthTxt: Text[2];
        YearTxt: Text[2];
        Result: Text[5];
    begin
        MonthTxt := Format(Date2DMY(ReceiptDate, 2));
        MonthTxt := PadStr('', 2 - StrLen(MonthTxt), '0') + MonthTxt;
        YearTxt := CopyStr(Format(Date2DMY(ReceiptDate, 3)), 3, 2);
        Result := MonthTxt + '-' + YearTxt;
        exit(Result);
    end;

    local procedure InsertLine(IAM: Record "IT Asset Management")
    var
        IAMLine: Record "IT Asset Management Subform";
    begin
        IAMLine.Init();
        IAMLine."IT Label" := IAM."Label IT";
        IAMLine."Line No" := 10000;
        IAMLine."User Name" := IAM.Requester;
        IAMLine."Tanggal Penyerahan" := IAM."Received Date";
        IAMLine.Division := IAM.Division;
        IAMLine.Region := IAM.Region;
        IAMLine.Level := IAM.Level;
        IAMLine."Entry No" := IAM."Entry No.";
        IAMLine.Insert();
    end;

    local procedure Check(): Boolean
    begin
        if Rec."Business Unit" = '' then exit(false);
        if Rec.Region = '' then exit(false);
        if Rec.Level = '' then exit(false);
        if Rec.Division = '' then exit(false);
        if Rec."Asset Type" = '' then exit(false);
        if Rec.Brand = '' then exit(false);
        if Rec."No Asset Accounting" = '' then exit(false);
        if Rec.Requester = '' then exit(false);
        if Rec."Serial Number" = '' then exit(false);
        if Rec.Descriptions = '' then exit(false);
        if Rec."Received Date" = 0D then exit(false);
        exit(true);
    end;
}