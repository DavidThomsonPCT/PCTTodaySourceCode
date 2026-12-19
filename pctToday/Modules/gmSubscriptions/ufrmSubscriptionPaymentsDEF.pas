unit ufrmSubscriptionPaymentsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxCurrencyEdit,
  cxTextEdit, System.UITypes;

type
  TfrmSubscriptionPaymentsDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    datPayments: TFDQuery;
    dsPayments: TDataSource;
    tvPayments: TcxGridDBTableView;
    lvPayments: TcxGridLevel;
    grdPayments: TcxGrid;
    tvPaymentsID: TcxGridDBColumn;
    tvPaymentsDescription: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSubscriptionPaymentsDEF: TfrmSubscriptionPaymentsDEF;

implementation

{$R *.dfm}

uses udmSubscriptions;

procedure TfrmSubscriptionPaymentsDEF.acCancelExecute(Sender: TObject);
begin
  datPayments.Cancel;
end;

procedure TfrmSubscriptionPaymentsDEF.acSaveExecute(Sender: TObject);
begin
  if datPayments.State in [dsEdit, dsInsert] then datPayments.Post;
end;

procedure TfrmSubscriptionPaymentsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datPayments.Active and (datPayments.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSubscriptionPaymentsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datPayments.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datPayments.Post
    else
      datPayments.Cancel;
  end;
end;

procedure TfrmSubscriptionPaymentsDEF.FormShow(Sender: TObject);
begin
  datPayments.Close;
  datPayments.Open();
end;

end.
