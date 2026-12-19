unit ufrmJobsList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit,
  cxDBEdit, cxLabel, Data.Win.ADODB, cxCurrencyEdit, cxCalendar, System.IniFiles;

type
  TfrmJobsList = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    qryJobsList: TADODataSet;
    dsJobsList: TDataSource;
    cxLabel1: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtSalesInitial: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtJobName: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtJobLocation: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edtContractor: TcxDBTextEdit;
    Panel1: TPanel;
    tvList: TcxGridDBTableView;
    lvList: TcxGridLevel;
    grdList: TcxGrid;
    tvListID: TcxGridDBColumn;
    tvListwonum: TcxGridDBColumn;
    tvListJobNum: TcxGridDBColumn;
    tvListPart: TcxGridDBColumn;
    tvListwoclass: TcxGridDBColumn;
    tvListStage: TcxGridDBColumn;
    tvListwocomments: TcxGridDBColumn;
    tvListRequest_Turned_In: TcxGridDBColumn;
    tvListwoapptdate: TcxGridDBColumn;
    tvListwoappt_loggedindate: TcxGridDBColumn;
    tvListJobID: TcxGridDBColumn;
    procedure tvListEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvListCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvListCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    FJobID, FWOID: integer;
    FWorkOrderPrinter, FBarCodePrinter: String;
    FUserID: String;
    { Private declarations }
    procedure GetWorkOrderDEF(const aWOID, aJobID: integer; aFromProdSchedule, aFromCustomSales: boolean);
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property WOID: integer read FWOID write FWOID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmJobsList: TfrmJobsList;

implementation

{$R *.dfm}

uses uDMWorkorder, ufrmWorkOrderDEF;

procedure TfrmJobsList.FormShow(Sender: TObject);
var
  iniFile : TIniFile;
  iniFileName : String;
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryJobsList.Close;
  qryJobsList.Parameters.ParamByName('JobNum').Value := qryJobInfo.FieldByName('JobNum').AsInteger;
  qryJobsList.Open;

  iniFileName := ExtractFilePath(Application.ExeName) + ExtractFileName(Application.ExeName);
  iniFileName := ChangeFileExt(iniFileName, '.ini');
  if FileExists(iniFileName) then
  begin
    iniFile := TiniFile.Create(iniFileName);
    FWorkOrderPrinter := iniFile.ReadString('Printers','WorkOrder','Error');
    FBarCodePrinter := iniFile.ReadString('Printers','BarCode','Error');
    iniFile.Free;
  end;
end;

procedure TfrmJobsList.GetWorkOrderDEF(const aWOID, aJobID: integer;
  aFromProdSchedule, aFromCustomSales: boolean);
var
  frmWorkOrderDEF: TfrmWorkOrderDEF;
begin
  Screen.Cursor:= crSQLWait;
  frmWorkOrderDEF := TfrmWorkOrderDEF.Create(Self);
  try
    frmWorkOrderDEF.WOID := aWOID;
    frmWorkOrderDEF.JobID := aJobID;
    frmWorkOrderDEF.WorkOrderPrinter := Self.FWorkOrderPrinter;
    frmWorkOrderDEF.BarCodePrinter := Self.FBarCodePrinter;
    frmWorkOrderDEF.UserID := FUserID;
    frmWOrkOrderDEF.FromProdSchedule := aFromProdSchedule;
    frmWOrkOrderDEF.FromCustomSales := aFromCustomSales;
    frmWorkOrderDEf.ShowModal;
  finally
    frmWorkOrderDEF.Release;
    Screen.Cursor:= crDefault;
  end;
end;

procedure TfrmJobsList.tvListCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
begin
  inherited;
  if tvList.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    iRecordID := tvList.Controller.SelectedRecords[0].RecordIndex;
    FJobID := StrToIntDef(VartoStr(tvList.DataController.GetValue(iRecordID, tvListJobID.Index)),0);
    FWOID := StrToIntDef(VartoStr(tvList.DataController.GetValue(iRecordID, tvListID.Index)),0);
  end;

  GetWorkOrderDEF(FWOID,FJobID,False,False);

  tvList.DataController.Search.Locate(tvListJobID.Index, IntToStr(FWOID));
  Screen.Cursor := crDefault;
end;

procedure TfrmJobsList.tvListCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmJobsList.tvListEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
