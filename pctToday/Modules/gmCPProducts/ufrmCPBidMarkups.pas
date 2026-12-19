unit ufrmCPBidMarkups;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxCurrencyEdit, cxDBEdit, cxLabel, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.UITypes;

type
  TfrmCPBidMarkups = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    datBidMarkUps: TFDQuery;
    dsBidMarkUps: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtTax: TcxDBCurrencyEdit;
    edtRiskThreshold: TcxDBCurrencyEdit;
    edtDelivery: TcxDBCurrencyEdit;
    edtMaterialRiskPremium: TcxDBCurrencyEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCPBidMarkups: TfrmCPBidMarkups;

implementation

{$R *.dfm}

uses udmCPProducts;

procedure TfrmCPBidMarkups.acCancelExecute(Sender: TObject);
begin
  datBidMarkUps.Cancel;
end;

procedure TfrmCPBidMarkups.acSaveExecute(Sender: TObject);
begin
  if datBidMarkUps.State in [dsEdit, dsInsert] then datBidMarkUps.Post;
end;

procedure TfrmCPBidMarkups.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datBidMarkUps.Active and (datBidMarkUps.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCPBidMarkups.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datBidMarkUps.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datBidMarkUps.Post
    else
      datBidMarkUps.Cancel;
  end;
end;

procedure TfrmCPBidMarkups.FormShow(Sender: TObject);
begin
  datBidMarkUps.Close;
  datBidMarkUps.Open();
end;

end.
