unit ufrmInstallExceptions;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, cxLabel,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  System.Actions, Vcl.ActnList, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxCalendar, cxCurrencyEdit, cxTextEdit, cxDropDownEdit,
  cxCheckBox, cxEditRepositoryItems, cxDataUtils, cxVariants, dxUIAClasses;

type
  TfrmInstallExceptions = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton5: TToolButton;
    btnAdmin: TToolButton;
    btnExceptions: TButton;
    ToolButton2: TToolButton;
    btnSave: TToolButton;
    btnCancelChanges: TToolButton;
    pnlExceptions: TJvCaptionPanel;
    tvExceptions: TcxGridDBTableView;
    lvExceptions: TcxGridLevel;
    grdExceptions: TcxGrid;
    datExceptions: TFDQuery;
    dsExceptions: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    tvExceptionsCalendarDays: TcxGridDBColumn;
    tvExceptionsBadgeNumber: TcxGridDBColumn;
    tvExceptionsFullName: TcxGridDBColumn;
    tvExceptionsBaseDailyHours: TcxGridDBColumn;
    tvExceptionsTotalHoursWorked: TcxGridDBColumn;
    tvExceptionsDifference: TcxGridDBColumn;
    tvExceptionsExceptionReason: TcxGridDBColumn;
    tvExceptionsApproved: TcxGridDBColumn;
    tvExceptionsExceptionResolvedBy: TcxGridDBColumn;
    tvExceptionsExceptionResolvedDate: TcxGridDBColumn;
    qryIsAdmin: TFDQuery;
    datExceptionsCalendarDays: TSQLTimeStampField;
    datExceptionsFullName: TStringField;
    datExceptionsBaseDailyHours: TIntegerField;
    datExceptionsTotalHoursWorked: TFMTBCDField;
    datExceptionsDifference: TFMTBCDField;
    datExceptionsApproved: TBooleanField;
    datExceptionsExceptionResolvedBy: TWideStringField;
    datExceptionsExceptionResolvedDate: TSQLTimeStampField;
    updExceptions: TFDCommand;
    datExceptionsChanged: TBooleanField;
    datExceptionsDateStartTime: TSQLTimeStampField;
    datExceptionsExceptionReason: TStringField;
    datExceptionsBadgeNumber: TIntegerField;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvExceptionsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvExceptionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure tvExceptionsApprovedPropertiesEditValueChanged(Sender: TObject);
    procedure datExceptionsBeforePost(DataSet: TDataSet);
  private
    FUserID: String;
    { Private declarations }
    function IsAdmin(const aUserID: String): boolean;
    procedure GetExceptions;
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmInstallExceptions: TfrmInstallExceptions;

implementation

{$R *.dfm}

uses udmInstallTaskTracking;

procedure TfrmInstallExceptions.acCancelExecute(Sender: TObject);
begin
  datExceptions.Cancel;
  GetExceptions;
end;

procedure TfrmInstallExceptions.acSaveExecute(Sender: TObject);
begin
  if datExceptions.State in [dsEdit] then datExceptions.Post;
  datExceptions.DisableControls;
  datExceptions.First;
  while not datExceptions.eof do
  begin
    if datExceptions.FieldByName('Changed').AsBoolean then
    begin
      updExceptions.ParamByName('BadgeNumber').AsString := datExceptions.FieldByName('BadgeNumber').AsString;
      updExceptions.ParamByName('DateOfException').AsDateTime := datExceptions.FieldByName('CalendarDays').AsDateTime;
      if not(datExceptions.FieldByName('ExceptionResolvedDate').IsNull) then
        updExceptions.ParamByName('ExceptionResolvedDate').AsDateTime := datExceptions.FieldByName('ExceptionResolvedDate').AsDateTime;
      updExceptions.ParamByName('ExceptionResolvedBy').AsString := datExceptions.FieldByName('ExceptionResolvedBy').AsString;
      updExceptions.Execute();
    end;
    datExceptions.Next;
  end;
  GetExceptions();
  tvExceptions.DataController.Groups.FullExpand;
  datExceptions.EnableControls;end;

procedure TfrmInstallExceptions.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datExceptions.Active and ((datExceptions.State in [dsEdit, dsInsert]) or (datExceptions.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmInstallExceptions.datExceptionsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('Changed').AsBoolean := True;
end;

procedure TfrmInstallExceptions.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmInstallExceptions.FormShow(Sender: TObject);
begin
  GetExceptions;
  btnAdmin.Enabled := IsAdmin(FUserID);
  tvExceptions.DataController.Groups.FullExpand;
end;

procedure TfrmInstallExceptions.GetExceptions;
begin
  datExceptions.Close;
  datExceptions.Open();
end;

function TfrmInstallExceptions.IsAdmin(const aUserID: String): boolean;
begin
  Result := False;
  qryIsAdmin.Close;
  qryIsAdmin.ParamByName('UserID').AsString := aUserID;
  qryIsAdmin.Open();
  if qryIsAdmin.RecordCount = 1 then
  begin
    Result := qryIsAdmin.FieldByName('AllowTimeCardExceptions').AsBoolean;
  end;
  qryIsAdmin.Close;
end;

procedure TfrmInstallExceptions.tvExceptionsApprovedPropertiesEditValueChanged(
  Sender: TObject);
var
  Edit: TcxCheckBox;
  Value: Double;
  View: TcxGridDBTableView;
  AnotherColumn: TcxGridColumn;
begin
  Edit := Sender as TcxCheckBox;
  if Edit.Checked then
  begin
    Value := Edit.EditValue;
    Edit.PostEditValue; // To 'stick' the new value in the active cell
    View := grdExceptions.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('ExceptionResolvedBy');
    View.DataController.SetEditValue(AnotherColumn.Index, FUserID, evsValue);
    AnotherColumn := View.GetColumnByFieldName('ExceptionResolvedDate');
    View.DataController.SetEditValue(AnotherColumn.Index, Now, evsValue);
  end
  else
  begin
    Value := Edit.EditValue;
    Edit.PostEditValue; // To 'stick' the new value in the active cell
    View := grdExceptions.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('ExceptionResolvedBy');
    View.DataController.SetEditValue(AnotherColumn.Index, NULL, evsValue);
    AnotherColumn := View.GetColumnByFieldName('ExceptionResolvedDate');
    View.DataController.SetEditValue(AnotherColumn.Index, NULL, evsValue);
  end;
end;

procedure TfrmInstallExceptions.tvExceptionsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmInstallExceptions.tvExceptionsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if btnAdmin.Down and (AItem = tvExceptionsApproved) then AAllow := True;
end;

end.
