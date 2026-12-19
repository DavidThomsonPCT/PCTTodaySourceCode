unit ufrmJobPriceScheduleDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ExtCtrls, cxContainer, Vcl.StdCtrls, cxMemo, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxTextEdit, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Data.Win.ADODB, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.UITypes;

type
  TfrmJobPriceScheduleDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsPriceSchedule: TDataSource;
    pnlPRiceschedule: TJvCaptionPanel;
    edtID: TcxDBTextEdit;
    edtLoggedBy: TcxDBTextEdit;
    edtName: TcxDBTextEdit;
    edtClosedDate: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    edtClosedBy: TcxDBDateEdit;
    edtDescription: TcxDBMemo;
    ID: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    qryAllowPriceSchedule: TFDQuery;
    datPriceSchedule: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datPriceScheduleNewRecord(DataSet: TDataSet);
    procedure btnAdminClick(Sender: TObject);
  private
    FPriceScheduleID: integer;
    FUserID: string;
    procedure LockDown(const aYes: Boolean);
    { Private declarations }
  public
    { Public declarations }
    property PriceScheduleID: integer read FPriceScheduleID write FPriceScheduleID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmJobPriceScheduleDEF: TfrmJobPriceScheduleDEF;

implementation

{$R *.dfm}

uses udmJobPriceSchedule;

procedure TfrmJobPriceScheduleDEF.acCancelExecute(Sender: TObject);
begin
  datPriceSchedule.Cancel;
end;

procedure TfrmJobPriceScheduleDEF.acSaveExecute(Sender: TObject);
begin
  if datPriceSchedule.State in [dsEdit, dsInsert] then datPriceSchedule.Post;
end;

procedure TfrmJobPriceScheduleDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datPriceSchedule.Active and (datPriceSchedule.State in [dsEdit, dsInsert]);
  acCancel.Enabled := datPriceSchedule.Active and (datPriceSchedule.State in [dsEdit, dsInsert]);
end;

procedure TfrmJobPriceScheduleDEF.btnAdminClick(Sender: TObject);
begin
  if btnAdmin.Down then
  begin
    LockDown(False);
  end
  else
  begin
    LockDown(True);
  end;
end;

procedure TfrmJobPriceScheduleDEF.datPriceScheduleNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmJobPriceScheduleDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datPriceSchedule.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datPriceSchedule.Post;
    end
    else
    begin
      datPriceSchedule.Cancel;
    end;
  end;
end;

procedure TfrmJobPriceScheduleDEF.FormShow(Sender: TObject);
begin
  LockDown(true);
  datPriceSchedule.Close;
  datPriceSchedule.ParamByName('PriceScheduleID').Value := FPriceScheduleID;
  datPriceSchedule.Open;

  btnAdmin.Enabled := False;
  qryAllowPriceSchedule.Close;
  qryAllowPriceSchedule.ParamByName('UserID').Value := FUserID;
  qryAllowPriceSchedule.Open;
  if (qryAllowPriceSchedule.RecordCount = 1) and
      (qryAllowPriceSchedule.FieldByName('AllowPriceSchedule').AsBoolean) then
  begin
    btnAdmin.Enabled := True;
  end;
end;

procedure TfrmJobPriceScheduleDEF.LockDown(const aYes: Boolean);
begin
  edtID.Enabled := not(aYes);
  edtLoggedDate.Enabled := not(aYes);
  edtLoggedBy.Enabled := not(aYes);
  edtName.Enabled := not(aYes);
  edtDescription.Enabled := not(aYes);
  edtClosedBy.Enabled := not(aYes);
  edtClosedDate.Enabled := not(aYes);
end;

end.
