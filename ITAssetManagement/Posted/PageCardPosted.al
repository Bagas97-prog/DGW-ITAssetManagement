page 50515 "Posted IT Asset Management"
{
    Caption = 'Posted IT Asset Management';
    PageType = Card;
    UsageCategory = Administration;
    SourceTable = "IT Asset Management";
    DataCaptionExpression = Judul;
    InsertAllowed = false;
    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            group("General")
            {
                Editable = EditAccess;
                field("Current User"; Rec."Current User")
                {
                    ApplicationArea = All;
                }
                field("Current Division"; Rec."Current Division")
                {
                    ApplicationArea = All;
                }
                field("Current Level"; Rec."Current Level")
                {
                    ApplicationArea = All;
                }
                field("Current Region"; Rec."Current Region")
                {
                    ApplicationArea = All;
                }
                field("Label IT"; Rec."Label IT")
                {
                    ApplicationArea = All;
                }
                field("Business Unit"; Rec."Business Unit")
                {
                    ApplicationArea = All;
                }
                field(Region; Rec.Region)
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
                field(Condition; Rec.Condition)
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
                field(KeepByIT; Rec.KeepByIT)
                {
                    Caption = 'Keep By IT';
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            }
            part(Users; "IT Asset Management Subform")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "Entry No" = field("Entry No.");
                UpdatePropagation = Both;
                Editable = EditAccess;
            }
            part(Apps; "IT Asset Installed App")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "Entry No" = field("Entry No.");
                UpdatePropagation = Both;
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(ChangeCondition)
            {
                Caption = 'Change Condition';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Edit;
                trigger OnAction()
                var
                    Choice: Integer;
                begin
                    Choice := Dialog.StrMenu('Good,Broke,On Service', 1);

                    case Choice of
                        1:
                            Rec.Validate("Condition", Rec."Condition"::Good);
                        2:
                            Rec.Validate("Condition", Rec."Condition"::Broke);
                        3:
                            Rec.Validate("Condition", Rec."Condition"::"On Service");
                        4:
                            Rec.Validate("Condition", Rec."Condition"::"ASA");
                    end;

                    if Choice <> 0 then begin
                        Rec.Modify();
                        Message('Condition updated.');
                    end;
                end;
            }
            action(GrantAccess)
            {
                Caption = 'Grant Access';
                Image = Lock;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Authorization: Record "IT Asset Permission Access";
                begin
                    Commit();
                    Authorization.Reset();
                    Authorization.FindFirst();
                    if Page.RunModal(Page::"IT Asset Permission Access", Authorization) = Action::LookupOK then begin
                        if Authorization.Password <> '@Ventra26!' then
                            Error('Wrong password.');
                        Authorization.Reset();
                        Authorization.FindFirst();
                        Authorization.Init();
                        Authorization.Password := '';
                        Authorization."Session ID" := SessionId();
                        Authorization."Authorize Date" := Today();
                        Authorization."Authorized By" := UserId();
                        Authorization.Modify();
                        ChangeAccess();
                        Message('Edit access granted.');
                    end;
                end;
            }
        }
    }
    var
        Judul: Text[50];
        EditAccess: Boolean;
        Auth: Record "IT Asset Permission Access";

    trigger OnOpenPage()
    begin
        Judul := '';
        if Rec."Label IT" = '' then Judul := 'Draft' Else Judul := Rec."Label IT";
        Auth.Reset();
        if Auth.FindFirst() then begin
            if (Today() = Auth."Authorize Date") AND (SessionId() = Auth."Session ID") then
                EditAccess := true
            else
                EditAccess := false;
        end;
    end;

    local procedure ChangeAccess()
    begin
        EditAccess := true;
        CurrPage.Update();
    end;
}