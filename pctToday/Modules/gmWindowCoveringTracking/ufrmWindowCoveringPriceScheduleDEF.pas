unit ufrmWindowCoveringPriceScheduleDEF;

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
  Vcl.ToolWin, System.UITypes;

type
  TfrmWindowCoveringPriceScheduleDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datPriceSchedule: TADODataSet;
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
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datPriceScheduleNewRecord(DataSet: TDataSet);
  private
    FPriceScheduleID: integer;
    FUserID: string;
    procedure SetPriceSchedule(const Value: integer);
    procedure SetUserID(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    property PriceScheduleID: integer read FPriceScheduleID write SetPriceSchedule;
    property UserID: string read FUserID write SetUserID;
  end;

var
  frmWindowCoveringPriceScheduleDEF: TfrmWindowCoveringPriceScheduleDEF;

implementation

{$R *.dfm}

uses udmWindowCoveringTracking;

procedure TfrmWindowCoveringPriceScheduleDEF.acCancelExecute(Sender: TObject);
begin
  datPriceSchedule.Cancel;
end;

procedure TfrmWindowCoveringPriceScheduleDEF.acSaveExecute(Sender: TObject);
begin
  if datPriceSchedule.State in [dsEdit, dsInsert] then datPriceSchedule.Post;
end;

procedure TfrmWindowCoveringPriceScheduleDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datPriceSchedule.Active and (datPriceSchedule.State in [dsEdit, dsInsert]);
  acCancel.Enabled := datPriceSchedule.Active and (datPriceSchedule.State in [dsEdit, dsInsert]);
end;

procedure TfrmWindowCoveringPriceScheduleDEF.datPriceScheduleNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmWindowCoveringPriceScheduleDEF.FormClose(Sender: TObject;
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

procedure TfrmWindowCoveringPriceScheduleDEF.FormShow(Sender: TObject);
begin
  datPriceSchedule.Close;
  datPriceSchedule.Parameters.ParamByName('PriceScheduleID').Value := FPriceScheduleID;
  datPriceSchedule.Open;
end;

procedure TfrmWindowCoveringPriceScheduleDEF.SetPriceSchedule(const Value: integer);
begin
  FPriceScheduleID := Value;
end;

procedure TfrmWindowCoveringPriceScheduleDEF.SetUserID(const Value: string);
begin
  FUserID := Value;
end;

end.
