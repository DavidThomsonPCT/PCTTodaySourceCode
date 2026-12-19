unit ufrmEditETLInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMemo, cxRichEdit,
  cxDBRichEdit, cxCurrencyEdit, cxDBEdit, cxLabel, dxBarBuiltInMenu, cxPC,
  System.UITypes;

type
  TfrmEditETLInfo = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    alDB: TActionList;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    tbPCT: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    Separator1: TToolButton;
    datETLInfo: TFDQuery;
    dsETLInfo: TDataSource;
    qryETL: TFDQuery;
    reNotes: TcxDBRichEdit;
    cxPageControl1: TcxPageControl;
    tsAccounting: TcxTabSheet;
    tsMFG: TcxTabSheet;
    pnlAccounting: TPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edtReceivableCollected: TcxDBCurrencyEdit;
    edtReceivableTotal: TcxDBCurrencyEdit;
    edtPayableAmount: TcxDBCurrencyEdit;
    pnlMFG: TPanel;
    cxLabel4: TcxLabel;
    edtProductivity: TcxDBCurrencyEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datETLInfoNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FETLID: integer;
    FUserID: string;
    FWeekNumber: integer;
    FYear: integer;
    { Private declarations }
  public
    { Public declarations }
    property ETLID: integer read FETLID write FETLID;
    property WeekNumber: integer read FWeekNumber write FWeekNumber;
    property Year: integer read FYear write FYear;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmEditETLInfo: TfrmEditETLInfo;

implementation

{$R *.dfm}

uses udmPctToday;

procedure TfrmEditETLInfo.acCancelExecute(Sender: TObject);
begin
  datETLInfo.Cancel;
end;

procedure TfrmEditETLInfo.acSaveExecute(Sender: TObject);
begin
  if datETLInfo.State in [dsInsert, dsEdit] then datETLInfo.Post;
end;

procedure TfrmEditETLInfo.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datETLInfo.Active and (datETLInfo.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmEditETLInfo.datETLInfoNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ETLID').AsInteger := FETLID;
  DataSet.FieldByName('WeekNumber').AsInteger := FWeekNumber;
  DataSet.FieldByName('Year').AsInteger := FYear;
end;

procedure TfrmEditETLInfo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datETLInfo.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datETLInfo.Post
    else
      datETLInfo.Cancel;
  end;
end;

procedure TfrmEditETLInfo.FormShow(Sender: TObject);
begin
  cxPageControl1.HideTabs := True;
  cxPageControl1.Visible := ((FETLID = 1) or (FETLID = 6));
  tsAccounting.Visible := FETLID = 1;
  tsMFG.Visible := FETLID = 6;

  qryETL.Close;
  qryETL.ParamByName('ETLID').AsInteger := FETLID;
  qryETL.Open();

  Self.Caption := qryETL.FieldByName('Description').AsString + ' Info DEF';
  JvCaptionPanel1.Caption := qryETL.FieldByName('Description').AsString + ' Info';
  qryETL.Close;

  datETLInfo.Close;
  datETLInfo.ParamByName('Year').Asinteger := FYear;
  datETLInfo.ParamByName('WeekNumber').Asinteger := FWeekNumber;
  datETLInfo.ParamByName('ETLID').Asinteger := FETLID;
  datETLInfo.Open();
end;

end.
