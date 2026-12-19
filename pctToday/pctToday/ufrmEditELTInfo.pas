unit ufrmEditELTInfo;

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
  TfrmEditELTInfo = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    alDB: TActionList;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    tbPCT: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    Separator1: TToolButton;
    datELTInfo: TFDQuery;
    dsELTInfo: TDataSource;
    qryELT: TFDQuery;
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
    cxLabel5: TcxLabel;
    edtProductivity: TcxDBCurrencyEdit;
    edtStorageCapacity: TcxDBCurrencyEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datELTInfoNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FELTID: integer;
    FUserID: string;
    FWeekNumber: integer;
    FYear: integer;
    { Private declarations }
  public
    { Public declarations }
    property ELTID: integer read FELTID write FELTID;
    property WeekNumber: integer read FWeekNumber write FWeekNumber;
    property Year: integer read FYear write FYear;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmEditELTInfo: TfrmEditELTInfo;

implementation

{$R *.dfm}

uses udmPctToday;

procedure TfrmEditELTInfo.acCancelExecute(Sender: TObject);
begin
  datELTInfo.Cancel;
end;

procedure TfrmEditELTInfo.acSaveExecute(Sender: TObject);
begin
  if datELTInfo.State in [dsInsert, dsEdit] then datELTInfo.Post;
end;

procedure TfrmEditELTInfo.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datELTInfo.Active and (datELTInfo.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmEditELTInfo.datELTInfoNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ELTID').AsInteger := FELTID;
  DataSet.FieldByName('WeekNumber').AsInteger := FWeekNumber;
  DataSet.FieldByName('Year').AsInteger := FYear;
end;

procedure TfrmEditELTInfo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datELTInfo.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datELTInfo.Post
    else
      datELTInfo.Cancel;
  end;
end;

procedure TfrmEditELTInfo.FormShow(Sender: TObject);
begin
  cxPageControl1.HideTabs := True;
  cxPageControl1.Visible := ((FELTID = 1) or (FELTID = 6));
  tsAccounting.Visible := FELTID = 1;
  tsMFG.Visible := FELTID = 6;

  qryELT.Close;
  qryELT.ParamByName('ELTID').AsInteger := FELTID;
  qryELT.Open();

  Self.Caption := qryELT.FieldByName('Description').AsString + ' Info DEF';
  JvCaptionPanel1.Caption := qryELT.FieldByName('Description').AsString + ' Info';
  qryELT.Close;

  datELTInfo.Close;
  datELTInfo.ParamByName('Year').Asinteger := FYear;
  datELTInfo.ParamByName('WeekNumber').Asinteger := FWeekNumber;
  datELTInfo.ParamByName('ELTID').Asinteger := FELTID;
  datELTInfo.Open();
end;

end.
