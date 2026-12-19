unit ufrmChangeLogSpecHome;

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
  cxDropDownEdit, System.UITypes;

type
  TfrmChangeLogSpecHome = class(TForm)
    tvChange: TcxGridDBTableView;
    lvChange: TcxGridLevel;
    grdChange: TcxGrid;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    datChangeLog: TADODataSet;
    dsChangeLog: TDataSource;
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
    updProductLineSpecHome: TADOCommand;
    tvChangeID: TcxGridDBColumn;
    tvChangeJobID: TcxGridDBColumn;
    tvChangeSpecHomeID: TcxGridDBColumn;
    tvChangeComments: TcxGridDBColumn;
    tvChangeLoggedBy: TcxGridDBColumn;
    tvChangeLoggedDate: TcxGridDBColumn;
    qrySpecHome: TADODataSet;
    dsSpecHome: TDataSource;
    tvChangeProductLineID: TcxGridDBColumn;
    qryProductLine: TADODataSet;
    dsProductLine: TDataSource;
    procedure tvChangeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure FormShow(Sender: TObject);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure datChangeLogBeforePost(DataSet: TDataSet);
    procedure tvChangeProductLineIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FJobID: integer;
    FProductLine: String;
    FUserID: String;
    FProductLineID: integer;
    procedure SetJobID(const Value: integer);
    procedure SetProductLine(const Value: String);
    procedure GetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write GetUserID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmChangeLogSpecHome: TfrmChangeLogSpecHome;

implementation

uses udmProductLines, ugasBinder;

{$R *.dfm}


procedure TfrmChangeLogSpecHome.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datChangeLog.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datChangeLog.Post
    else
      datChangeLog.Cancel;
  end;
end;

procedure TfrmChangeLogSpecHome.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  qrySpecHome.Close;
  qrySpecHome.Open;

  qryProductLine.Close;
  qryProductLine.Open;

  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('JobID').Value := FJobID;
  datChangeLog.Open;
end;

procedure TfrmChangeLogSpecHome.GetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmChangeLogSpecHome.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmChangeLogSpecHome.SetProductLine(const Value: String);
begin
  FProductLine := Value;
end;

procedure TfrmChangeLogSpecHome.tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmChangeLogSpecHome.tvChangeColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmChangeLogSpecHome.tvChangeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmChangeLogSpecHome.tvChangeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChange.Controller.FocusedRowIndex = -1) and
    ((AItem = tvChangeSpecHomeID) or
     (AItem = tvChangeComments))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmChangeLogSpecHome.tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogSpecHome.tvChangeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvChange.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogSpecHome.tvChangeProductLineIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, '1')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, '2')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, '3')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, '4')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, '5')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, '6')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, '7')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, '8')) then AStyle := gasBinder.styWindow;
  if (ContainsText(ProductLine, '9')) then AStyle := gasBinder.styDesign;
end;

procedure TfrmChangeLogSpecHome.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
end;

procedure TfrmChangeLogSpecHome.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
end;

procedure TfrmChangeLogSpecHome.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datChangeLog.Active and (datChangeLog.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangeLogSpecHome.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updProductLineSpecHome.Parameters.ParamByName('JobID').Value := FJobID;
  updProductLineSpecHome.Parameters.ParamByName('SpecHomeID').Value := DataSet.FieldByName('SpecHomeID').AsInteger;
  updProductLineSpecHome.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
  updProductLineSpecHome.Execute;
end;

procedure TfrmChangeLogSpecHome.datChangeLogBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('SpecHomeID').IsNull then
  begin
    MessageDlg('Please select a Spec Home or Buyer.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter some Comments.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmChangeLogSpecHome.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('ProductLineID').AsInteger := FProductLineID;
end;

end.
