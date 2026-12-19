unit ufrmSubscriptionPeriodsDEF;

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
  TfrmSubscriptionPeriodsDEF = class(TForm)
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
    datPeriods: TFDQuery;
    dsPeriods: TDataSource;
    tvPeriods: TcxGridDBTableView;
    lvPeriods: TcxGridLevel;
    grdPeriods: TcxGrid;
    tvPeriodsID: TcxGridDBColumn;
    tvPeriodsRenewalPeriod: TcxGridDBColumn;
    tvPeriodsMultiplier: TcxGridDBColumn;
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
  frmSubscriptionPeriodsDEF: TfrmSubscriptionPeriodsDEF;

implementation

{$R *.dfm}

uses udmSubscriptions;

procedure TfrmSubscriptionPeriodsDEF.acCancelExecute(Sender: TObject);
begin
  datPeriods.Cancel;
end;

procedure TfrmSubscriptionPeriodsDEF.acSaveExecute(Sender: TObject);
begin
  if datPeriods.State in [dsEdit, dsInsert] then datPeriods.Post;
end;

procedure TfrmSubscriptionPeriodsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datPeriods.Active and (datPeriods.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSubscriptionPeriodsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datPeriods.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datPeriods.Post
    else
      datPeriods.Cancel;
  end;
end;

procedure TfrmSubscriptionPeriodsDEF.FormShow(Sender: TObject);
begin
  datPeriods.Close;
  datPeriods.Open();
end;

end.
