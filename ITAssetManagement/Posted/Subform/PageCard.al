page 50512 "IT Asset Management Card Part"
{
    Caption = 'IT Asset Management Card Part';
    PageType = Card;
    UsageCategory = Administration;
    SourceTable = "IT Asset Management Subform";
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(UserBefore)
            {
                Caption = 'User Sebelumnya';
                field("IT Label"; Rec."IT Label")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("User Name"; Rec."User Name")
                {
                    Caption = 'Dari User';
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Division; Rec.Division)
                {
                    Caption = 'Dari Divisi';
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Level; Rec.Level)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Region; Rec.Region)
                {
                    Caption = 'Ke Region';
                    Editable = false;
                    ApplicationArea = All;
                }
                field(RetRes; RetRes)
                {
                    Caption = 'Alasan';
                    ApplicationArea = All;
                }
                field(RetDateL; RetDateL)
                {
                    Caption = 'Tanggal';
                    ApplicationArea = All;
                }
            }
            group(UserAfter)
            {
                Caption = 'User Selanjutnya';
                field(User; User)
                {
                    Caption = 'Penerima';
                    ApplicationArea = All;
                    TableRelation = "IAM User"."User Code";
                }
                field(Div; Divs)
                {
                    Caption = 'Divisi';
                    ApplicationArea = All;
                    TableRelation = "IAM Division"."Division Code";
                }
                field(Lev; Lev)
                {
                    Caption = 'Level';
                    ApplicationArea = All;
                    TableRelation = "IAM User Level"."Level Code";
                }

                field(Reg; Reg)
                {
                    Caption = 'Region';
                    ApplicationArea = All;
                    TableRelation = "IAM Region"."Region Code";
                }
                field(RecDate; RecDate)
                {
                    Caption = 'Tanggal Penyerahan';
                    ApplicationArea = All;
                }
                field(Condition; Condition)
                {
                    ApplicationArea = All;
                }

                field(OnIT; OnIT)
                {
                    Caption = 'Keep by IT';
                    ApplicationArea = All;
                }

            }
        }
    }
    actions
    {
        area(Creation)
        {
            action(Post)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Post;

                trigger OnAction()
                begin
                    Submit();
                end;
            }
        }
    }
    var
        Reg: code[50];
        Divs: Code[50];
        User: Code[50];
        Lev: Code[50];
        RecDate: Date;
        RetRes: Text[250];
        RetDateL: Date;
        OnIT: Boolean;
        Condition: Option Good,Broken,Disposed;

    trigger OnOpenPage()
    var
        IAM: Record "IT Asset Management";
    begin
        IAM.Get(Rec."Entry No");
        OnIT := IAM.KeepByIT;
        Condition := IAM.Condition;
    end;

    local procedure Submit()
    begin
        SubmitBAST()
    end;

    local procedure SubmitBAST()
    var
        IAMS: Record "IT Asset Management Subform";
        IAM: Record "IT Asset Management";
    begin
        if not EmptyCheck() then
            Error('Data belum lengkap')
        else begin
            Rec."Alasan Pengembalian" := RetRes;
            Rec."Tanggal Pengembalian" := RetDateL;
            Rec.Modify();
            IAMS.Init();
            IAMS."IT Label" := Rec."IT Label";
            IAMS."Line No" := Rec."Line No" + 10000;
            IAMS."Entry No" := Rec."Entry No";
            IAMS."User Name" := User;
            IAMS."Tanggal Penyerahan" := RecDate;
            IAMS.Division := Divs;
            IAMS.Level := Lev;
            IAMS.Region := Reg;
            IAMS.Insert();
            IAM.Get(Rec."Entry No");
            IAM.KeepByIT := OnIT;
            IAM."Current User" := User;
            IAM."Current Region" := Reg;
            IAM."Current Division" := Divs;
            IAM."Current Level" := Lev;
            IAM.Modify();
            Page.Run(Page::"Posted IT Asset Management", IAM);
            CurrPage.Close();
        end;

    end;

    local procedure EmptyCheck(): Boolean
    begin
        if (Reg = '') or
           (Divs = '') or
           (Lev = '') or
           (User = '') or
           (RecDate = 0D) or
           (RetRes = '') or
           (RetDateL = 0D) then
            exit(false);
        exit(true);
    end;

}