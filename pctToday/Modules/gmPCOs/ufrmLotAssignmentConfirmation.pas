unit ufrmLotAssignmentConfirmation;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxDBLabel, cxLabel, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmLotAssignmentConfirmation = class(TForm)
    qryConfirm: TFDQuery;
    dsConfirm: TDataSource;
    Button1: TButton;
    Button2: TButton;
    Panel1: TPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    lbCompleteCount: TcxDBLabel;
    lbFinalizedCount: TcxDBLabel;
    lbShippedCount: TcxDBLabel;
    lbComplete: TcxLabel;
    lbFinalized: TcxLabel;
    lbShipped: TcxLabel;
    procedure FormShow(Sender: TObject);
  private
    FProjectID: integer;
    FPCONumber: integer;
    FTotal: integer;
    FShipped: integer;
    FFinalized: integer;
    FComplete: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property PCONumber: integer read FPCONumber write FPCONumber;
    property Total: integer read FTotal write FTotal;
    property Shipped: integer read FShipped write FShipped;
    property Finalized: integer read FFinalized write FFinalized;
    property Complete: integer read FComplete write FComplete;
  end;

var
  frmLotAssignmentConfirmation: TfrmLotAssignmentConfirmation;

implementation

{$R *.dfm}

uses udmPCOs;

procedure TfrmLotAssignmentConfirmation.FormShow(Sender: TObject);
begin
//  qryConfirm.Close;
//  qryConfirm.ParamByName('ProjectID').AsInteger := FProjectID;
//  qryConfirm.Open();

//  cxLabel1.Caption := StringReplace(cxLabel1.Caption,'<Lots>',qryConfirm.FieldByName('LotCount').AsString,[]);

  cxLabel1.Caption := StringReplace(cxLabel1.Caption,'<Lots>',IntToStr(Total),[]);
  cxLabel1.Caption := StringReplace(cxLabel1.Caption,'<PCONumber>',IntToStr(FPCONumber),[]);
  lbComplete.Caption := IntToStr(FComplete);
  lbFinalized.Caption := IntToStr(FFinalized);
  lbShipped.Caption := IntToStr(FShipped);
end;

end.
