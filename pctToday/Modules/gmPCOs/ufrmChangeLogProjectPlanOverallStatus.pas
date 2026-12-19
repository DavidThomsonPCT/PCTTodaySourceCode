unit ufrmChangeLogProjectPlanOverallStatus;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, System.StrUtils,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxDBLookupComboBox, cxTextEdit, cxCalendar, ToolWin,
  ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, System.Actions, Vcl.ActnList, cxCurrencyEdit,
  cxDropDownEdit, System.UITypes, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, cxContainer, cxLabel;

type
  TfrmChangeLogProjectPlanOverallStatus = class(TForm)
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    cxReadOnly: TcxStyle;
    datChangeLog: TFDQuery;
    dsChangeLog: TDataSource;
    qryPCOStatus: TFDQuery;
    dsPCOStatus: TDataSource;
    updStatus: TFDCommand;
    grdChangeLog: TcxGrid;
    tvChangeLog: TcxGridDBTableView;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogProjectPlanOverallStatusID: TcxGridDBColumn;
    tvChangeLogNotes: TcxGridDBColumn;
    tvChangeLogLoggedBy: TcxGridDBColumn;
    tvChangeLogLoggedDate: TcxGridDBColumn;
    lvChangeLog: TcxGridLevel;
    cxLabel1: TcxLabel;
    edtPlan: TcxTextEdit;
    tvChangeLogProjectID: TcxGridDBColumn;
    tvChangeLogPCOID: TcxGridDBColumn;
    tvChangeLogPlanID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure tvChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangeLogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FUserID: String;
    FPlan: String;
    FProjectID: integer;
    FPCOID: integer;
    FPlanID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property PCOID: integer read FPCOID write FPCOID;
    property PlanID: integer read FPlanID write FPlanID;
    property Plan: String read FPlan write FPlan;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmChangeLogProjectPlanOverallStatus: TfrmChangeLogProjectPlanOverallStatus;

implementation

uses udmPCOs;

{$R *.dfm}


procedure TfrmChangeLogProjectPlanOverallStatus.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (dsChangeLog.DataSet.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      dsChangeLog.DataSet.Post
    else
      dsChangeLog.DataSet.Cancel;
  end;
end;

procedure TfrmChangeLogProjectPlanOverallStatus.FormShow(Sender: TObject);
begin
  qryPCOStatus.Close;
  qryPCOStatus.Open();

  edtPlan.Text := FPlan;

  datChangeLog.Close;
  datChangeLog.ParamByName('ProjectID').AsInteger := FProjectID;
  datChangeLog.ParamByName('PCOID').AsInteger := FPCOID;
  datChangeLog.ParamByName('PlanID').AsInteger := FPlanID;
  datChangeLog.Open();

  Toolbar1.SetFocus;
end;

procedure TfrmChangeLogProjectPlanOverallStatus.tvChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmChangeLogProjectPlanOverallStatus.tvChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmChangeLogProjectPlanOverallStatus.tvChangeLogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmChangeLogProjectPlanOverallStatus.tvChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChangeLog.Controller.FocusedRowIndex = -1) and
      ((AItem = tvChangeLogProjectPlanOverallStatusID) or
       (AItem = tvChangeLogNotes))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmChangeLogProjectPlanOverallStatus.tvChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogProjectPlanOverallStatus.tvChangeLogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogProjectPlanOverallStatus.acCancelExecute(Sender: TObject);
begin
  dsChangeLog.DataSet.Cancel;
end;

procedure TfrmChangeLogProjectPlanOverallStatus.acSaveExecute(Sender: TObject);
begin
  if dsChangeLog.DataSet.State in [dsEdit, dsInsert] then dsChangeLog.DataSet.Post;
end;

procedure TfrmChangeLogProjectPlanOverallStatus.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    dsChangeLog.DataSet.Active and (dsChangeLog.DataSet.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangeLogProjectPlanOverallStatus.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updStatus.ParamByName('ProjectID').AsInteger := FProjectID;
  updStatus.ParamByName('PCOID').AsInteger := FPCOID;
  updStatus.ParamByName('PlanID').AsInteger := FPlanID;
  updStatus.ParamByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  updStatus.ParamByName('PCONotes').AsString := DataSet.FieldByName('Notes').AsString;
  updStatus.ParamByName('UserID').AsString := FUSerID;
  updStatus.Execute;
end;

procedure TfrmChangeLogProjectPlanOverallStatus.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('PCOID').AsInteger := FPCOID;
  DataSet.FieldByName('PlanID').AsInteger := FPlanID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

end.

