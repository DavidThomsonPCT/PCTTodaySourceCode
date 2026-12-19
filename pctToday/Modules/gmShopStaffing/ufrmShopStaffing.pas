unit ufrmShopStaffing;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, dxmdaset, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids, dxBarBuiltInMenu, cxGraphics,
  dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters, Vcl.ExtCtrls,
  cxPC, cxContainer, cxEdit, Vcl.ComCtrls, dxCore, cxDateUtils, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxTextEdit, cxCheckBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls,
  Vcl.ToolWin, cxLabel, cxMaskEdit, cxDropDownEdit, cxCalendar, System.StrUtils,
  cxCurrencyEdit, Vcl.Menus, System.UITypes, cxDataUtils, System.Types,
  cxGridDBTableView, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPSContainerLnk, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorLnks, dxGDIPlusClasses, cxImage, uPCTSecureForm;

type
  TfrmShopStaffing = class(TPCTSecureForm)
    qryEmployees: TFDQuery;
    dsEmployees: TDataSource;
    datCrossTrained: TFDQuery;
    dsCrossTrained: TDataSource;
    qryStaff: TFDQuery;
    dsStuff: TDataSource;
    datMoved: TdxMemData;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
    ToDept: TStringField;
    FromDept: TStringField;
    dsMoved: TDataSource;
    datCrossTrainedEmployeeID: TIntegerField;
    datCrossTrainedFullName: TWideStringField;
    datCrossTrainedCrossDepartment: TStringField;
    datCrossTrainedMove: TBooleanField;
    mReport: TdxMemData;
    mReportDept01: TStringField;
    mReportDept02: TStringField;
    mReportDept03: TStringField;
    mReportDept04: TStringField;
    mReportDept05: TStringField;
    mReportDept06: TStringField;
    mReportDept07: TStringField;
    mReportDept08: TStringField;
    mReportDept09: TStringField;
    mReportDept10: TStringField;
    mReportDept11: TStringField;
    mReportDept12: TStringField;
    mReportDept13: TStringField;
    mReportDept14: TStringField;
    mReportDept15: TStringField;
    mReportDept16: TStringField;
    mReportEmpID01: TIntegerField;
    mReportEmpID02: TIntegerField;
    mReportEmpID03: TIntegerField;
    mReportEmpID04: TIntegerField;
    mReportEmpID05: TIntegerField;
    mReportEmpID06: TIntegerField;
    mReportEmpID07: TIntegerField;
    mReportEmpID08: TIntegerField;
    mReportEmpID09: TIntegerField;
    mReportEmpID10: TIntegerField;
    mReportEmpID11: TIntegerField;
    mReportEmpID12: TIntegerField;
    mReportEmpID13: TIntegerField;
    mReportEmpID14: TIntegerField;
    mReportEmpID15: TIntegerField;
    mReportEmpID16: TIntegerField;
    dsReport: TDataSource;
    mReportRow: TIntegerField;
    qryDepartments: TFDQuery;
    qrySummary: TFDQuery;
    updCallins: TFDCommand;
    delCallin: TFDCommand;
    dsCrossTraining: TDataSource;
    qryCrossTraining: TFDQuery;
    qryUser: TFDQuery;
    mmEmployee: TMainMenu;
    Employee1: TMenuItem;
    CancelCallin1: TMenuItem;
    EmployeePTO1: TMenuItem;
    qryEmployeesEmployeeID: TFMTBCDField;
    qryEmployeesGroup: TWideStringField;
    qryEmployeesFullName: TWideStringField;
    qryEmployeesHireDate: TSQLTimeStampField;
    qryEmployeesTermDate: TSQLTimeStampField;
    qryEmployeesSubDept: TWideStringField;
    qryEmployeesDepartment: TStringField;
    qryEmployeesPTODate: TSQLTimeStampField;
    qryEmployeesCallIn: TBooleanField;
    qryEmployeesPartial: TBooleanField;
    qryEmployeesLOA: TBooleanField;
    qryEmployeesSortIndex: TIntegerField;
    qryEmployeesReportDepartment: TStringField;
    qryEmployeesRow: TLargeintField;
    dsSummary: TDataSource;
    qrySummaryDepartment: TStringField;
    qrySummaryIncludeInAvailable: TIntegerField;
    qrySummaryWorkLoad: TFloatField;
    qrySummaryAvailable: TIntegerField;
    qryBandSummary: TFDQuery;
    qryBandSummaryDepartment: TStringField;
    qryBandSummaryIncludeInAvailable: TBooleanField;
    qryBandSummaryWorkLoad: TFloatField;
    qryBandSummaryAvailable: TIntegerField;
    dsBandSummary: TDataSource;
    updCancelTimeOff: TFDCommand;
    qryWorkLoadBodies: TFDQuery;
    qryEmployeesDeptColumnName: TStringField;
    qrySummaryDeptColumnName: TStringField;
    qryBandSummaryDeptColumnName: TStringField;
    datMovedOriginalDept: TStringField;
    datMovedOriginalRow: TIntegerField;
    pnlMain: TPanel;
    pnlTop: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    lbTotalWorkload: TLabel;
    lbTotalAvailable: TLabel;
    Label3: TLabel;
    lbAdjustedTeamMembers: TLabel;
    dtSchedule: TcxDateEdit;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnRefresh: TToolButton;
    ToolButton1: TToolButton;
    btnPrint: TToolButton;
    btnCallIn: TButton;
    btnSkills: TButton;
    cxImage1: TcxImage;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    btnCancelTimeOff: TButton;
    btnPartial: TButton;
    pnlSchedule: TPanel;
    pnlCross: TPanel;
    grdCross: TcxGrid;
    tvCross: TcxGridDBBandedTableView;
    tvCrossID: TcxGridDBBandedColumn;
    tvCrossCROS01: TcxGridDBBandedColumn;
    tvCrossHOURS01: TcxGridDBBandedColumn;
    tvCrossEMPID01: TcxGridDBBandedColumn;
    tvCrossCROS02: TcxGridDBBandedColumn;
    tvCrossHOURS02: TcxGridDBBandedColumn;
    tvCrossEMPID02: TcxGridDBBandedColumn;
    tvCrossCROS03: TcxGridDBBandedColumn;
    tvCrossHOURS03: TcxGridDBBandedColumn;
    tvCrossEMPID03: TcxGridDBBandedColumn;
    tvCrossCROS04: TcxGridDBBandedColumn;
    tvCrossHOURS04: TcxGridDBBandedColumn;
    tvCrossEMPID04: TcxGridDBBandedColumn;
    tvCrossCROS05: TcxGridDBBandedColumn;
    tvCrossHOURS05: TcxGridDBBandedColumn;
    tvCrossEMPID05: TcxGridDBBandedColumn;
    tvCrossCROS06: TcxGridDBBandedColumn;
    tvCrossHOURS06: TcxGridDBBandedColumn;
    tvCrossEMPID06: TcxGridDBBandedColumn;
    tvCrossCROS07: TcxGridDBBandedColumn;
    tvCrossHOURS07: TcxGridDBBandedColumn;
    tvCrossEMPID07: TcxGridDBBandedColumn;
    tvCrossCROS08: TcxGridDBBandedColumn;
    tvCrossHOURS08: TcxGridDBBandedColumn;
    tvCrossEMPID08: TcxGridDBBandedColumn;
    tvCrossCROS09: TcxGridDBBandedColumn;
    tvCrossHOURS09: TcxGridDBBandedColumn;
    tvCrossEMPID09: TcxGridDBBandedColumn;
    tvCrossCROS10: TcxGridDBBandedColumn;
    tvCrossHOURS10: TcxGridDBBandedColumn;
    tvCrossEMPID10: TcxGridDBBandedColumn;
    tvCrossCROS11: TcxGridDBBandedColumn;
    tvCrossHOURS11: TcxGridDBBandedColumn;
    tvCrossEMPID11: TcxGridDBBandedColumn;
    tvCrossCROS12: TcxGridDBBandedColumn;
    tvCrossHOURS12: TcxGridDBBandedColumn;
    tvCrossEMPID12: TcxGridDBBandedColumn;
    tvCrossCROS13: TcxGridDBBandedColumn;
    tvCrossHOURS13: TcxGridDBBandedColumn;
    tvCrossEMPID13: TcxGridDBBandedColumn;
    lvCross: TcxGridLevel;
    qrySummaryDiff: TIntegerField;
    qryBandSummaryDiff: TIntegerField;
    grdSchedule: TcxGrid;
    tvSchedule: TcxGridDBBandedTableView;
    tvScheduleID: TcxGridDBBandedColumn;
    tvScheduleDept01: TcxGridDBBandedColumn;
    tvScheduleEmpID01: TcxGridDBBandedColumn;
    tvScheduleDept02: TcxGridDBBandedColumn;
    tvScheduleEmpID02: TcxGridDBBandedColumn;
    tvScheduleDept03: TcxGridDBBandedColumn;
    tvScheduleEmpID03: TcxGridDBBandedColumn;
    tvScheduleDept04: TcxGridDBBandedColumn;
    tvScheduleEmpID04: TcxGridDBBandedColumn;
    tvScheduleDept05: TcxGridDBBandedColumn;
    tvScheduleEmpID05: TcxGridDBBandedColumn;
    tvScheduleDept06: TcxGridDBBandedColumn;
    tvScheduleEmpID06: TcxGridDBBandedColumn;
    tvScheduleDept07: TcxGridDBBandedColumn;
    tvScheduleEmpID07: TcxGridDBBandedColumn;
    tvScheduleDept08: TcxGridDBBandedColumn;
    tvScheduleEmpID08: TcxGridDBBandedColumn;
    tvScheduleDept09: TcxGridDBBandedColumn;
    tvScheduleEmpID09: TcxGridDBBandedColumn;
    tvScheduleDept10: TcxGridDBBandedColumn;
    tvScheduleEmpID10: TcxGridDBBandedColumn;
    tvScheduleDept11: TcxGridDBBandedColumn;
    tvScheduleEmpID11: TcxGridDBBandedColumn;
    tvScheduleDept12: TcxGridDBBandedColumn;
    tvScheduleEmpID12: TcxGridDBBandedColumn;
    tvScheduleDept13: TcxGridDBBandedColumn;
    tvScheduleEmpID13: TcxGridDBBandedColumn;
    tvScheduleDept14: TcxGridDBBandedColumn;
    tvScheduleEmpID14: TcxGridDBBandedColumn;
    tvScheduleDept15: TcxGridDBBandedColumn;
    tvScheduleCEmpID15: TcxGridDBBandedColumn;
    tvScheduleDept16: TcxGridDBBandedColumn;
    tvScheduleEmpID16: TcxGridDBBandedColumn;
    lvSchedule: TcxGridLevel;
    dxPrinter: TdxComponentPrinter;
    dxPrinterLink1: TdxCustomContainerReportLink;
    procedure FormShow(Sender: TObject);
    procedure tvScheduleCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvScheduleCustomDrawBandHeader(Sender: TcxGridBandedTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridBandHeaderViewInfo;
      var ADone: Boolean);
    procedure tvScheduleDEPT01StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnCallInClick(Sender: TObject);
    procedure btnSkillsClick(Sender: TObject);
    procedure dtSchedulePropertiesCloseUp(Sender: TObject);
    procedure dtSchedulePropertiesInitPopup(Sender: TObject);
    procedure CancelCallin1Click(Sender: TObject);
    procedure EmployeePTO1Click(Sender: TObject);
    procedure tvCrossStartDrag(Sender: TObject; var DragObject: TDragObject);
    procedure tvScheduleDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure tvScheduleDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure tvCrossMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure qryBandSummaryCalcFields(DataSet: TDataSet);
    procedure btnPrintClick(Sender: TObject);
    procedure btnCancelTimeOffClick(Sender: TObject);
    procedure btnPartialClick(Sender: TObject);
    procedure tvScheduleMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvScheduleStartDrag(Sender: TObject; var DragObject: TDragObject);
    procedure tvCrossDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure tvCrossDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure tvCrossCROS01StylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure qrySummaryCalcFields(DataSet: TDataSet);
  private
    FEmployeeCount, FAlternateBandCaption: TStringList;
    sEmployeeID, sEmployeeName : String;
    FColumnName: Variant;
    ClickPoint: TPoint;
    bAllowPTO: boolean;
    procedure AddWorkload;
    procedure CallIn(const aEmployeeID, aEmployeeName: String);
    procedure CancelCallIn(const aEmployeeID, aEmployeeName: String);
    procedure SaveHeadings;
    procedure ResetHeadings;
    procedure SetHeadings;
    procedure RefreshData;
    procedure FindStaff(const aNeed, aFrom: String);
    procedure BuildSchedule;
    procedure BuildCrossTraining;
    procedure AddFinalRow;
    procedure CancelTimeOff(const aEmployeeID, aEmployeeName: String);
    procedure Partial(const aEmployeeID, aEmployeeName: String);
    procedure AddToEmployees(const aFullName, aFromDept, aToDept: String);
    procedure DelFromEmployees(const aFullName, aFromDept, aToDept: String);
    procedure ChangeBandCaption(const aDepartment: String);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmShopStaffing: TfrmShopStaffing;

implementation

{$R *.dfm}

uses uGasBinder, udmShopStaffing, ufrmEmployeeSkillMatrix, ufrmEmployeePTO,
  ufrmPartial;

type
  TcxDragCellControlObject = class(TcxDragControlObject)
  public
    DragRecord: Integer;
    DragItem: Integer;
  end;

procedure TfrmShopStaffing.AddFinalRow;
begin
  if mReport.Locate('Row',9999,[]) then
  begin
    mReport.Delete;
  end;
  mReport.Append;
  mReport.FieldByName('Row').AsInteger := 9999;
  mReport.FieldByName('DEPT01').AsString := '1';
  mReport.FieldByName('DEPT02').AsString := '2';
  mReport.FieldByName('DEPT03').AsString := '3';
  mReport.FieldByName('DEPT04').AsString := '4';
  mReport.FieldByName('DEPT05').AsString := '5';
  mReport.FieldByName('DEPT06').AsString := '6';
  mReport.FieldByName('DEPT07').AsString := '7';
  mReport.FieldByName('DEPT08').AsString := '8';
  mReport.FieldByName('DEPT09').AsString := '9';
  mReport.FieldByName('DEPT10').AsString := '10';
  mReport.FieldByName('DEPT11').AsString := '11';
  mReport.FieldByName('DEPT12').AsString := '12';
  mReport.FieldByName('DEPT13').AsString := '13';
  mReport.FieldByName('DEPT14').AsString := '14';
  mReport.FieldByName('DEPT15').AsString := '15';
  mReport.FieldByName('DEPT16').AsString := '16';
  mReport.Post;
end;

procedure TfrmShopStaffing.AddToEmployees(const aFullName, aFromDept, aToDept: String);
var
  sFullName: String;
  iRow, iOriginalRow: integer;
  sFromDept, sDragFromDept, sToDept, sOriginalDept: String;
  sSummaryFromDept, sSummaryToDept: String;
begin
  inherited;

  if ContainsText(aFromDept,'tvCross') then sDragFromDept := StringReplace(aFromDept,'tvCross','',[]);
  if ContainsText(aFromDept,'tvSchedule') then sDragFromDept := StringReplace(aFromDept,'tvSchedule','',[]);

  sToDept := StringReplace(aToDept,'tvSchedule','',[]);

  sFullName := Copy(aFullName, Pos('-',aFullName)+1, Length(aFullName) - Pos('-',aFullName));

  qryEmployees.Filter := 'DeptColumnName = '+QuotedStr(sToDept);
  qryEmployees.Filtered := True;
  iRow := qryEmployees.RecordCount + 1;
  qryEmployees.Filtered := False;

  if not(datMoved.Locate('FullName',sFullName,[loCaseInsensitive])) then
  begin
    if qryEmployees.Locate('FullName',sFullName,[loCaseInsensitive]) then
    begin
      sOriginalDept := qryEmployees.FieldByName('DeptColumnName').AsString;
      qryEmployees.Edit;
      sFromDept := qryEmployees.FieldByName('DeptColumnName').AsString;
      qryEmployees.FieldByName('DeptColumnName').AsString := sToDept;
      iOriginalRow := qryEmployees.FieldByName('Row').AsInteger;
      qryEmployees.FieldByName('Row').AsInteger := iRow;
      qryEmployees.Post;
    end;

    if qrySummary.Locate('DeptColumnName',sToDept,[loCaseInsensitive]) then
    begin
      qrySummary.Edit;
      qrySummary.FieldByName('Available').AsInteger := qrySummary.FieldByName('Available').AsInteger + 1;
      qrySummary.Post;
    end;

    if qrySummary.Locate('DeptColumnName',sFromDept,[loCaseInsensitive]) then
    begin
      qrySummary.Edit;
      qrySummary.FieldByName('Available').AsInteger := qrySummary.FieldByName('Available').AsInteger - 1;
      qrySummary.Post;
    end;

    if sFromDept = 'Dept03' then sSummaryFromDept := 'Dept02'
    else
    if sFromDept = 'Dept09' then sSummaryFromDept := 'Dept08'
    else
    if sFromDept = 'Dept12' then sSummaryFromDept := 'Dept11'
    else
    if sFromDept = 'Dept14' then sSummaryFromDept := 'Dept13'
    else
      sSummaryFromDept := sFromDept;

    if sToDept = 'Dept03' then sSummaryToDept := 'Dept02'
    else
    if sToDept = 'Dept09' then sSummaryToDept := 'Dept08'
    else
    if sToDept = 'Dept12' then sSummaryToDept := 'Dept11'
    else
    if sToDept = 'Dept14' then sSummaryToDept := 'Dept13'
    else
      sSummaryToDept := sToDept;

    if qryBandSummary.Locate('DeptColumnName',sSummaryFromDept,[loCaseInsensitive]) then
    begin
      qryBandSummary.Edit;
      qryBandSummary.FieldByName('Available').AsInteger := qryBandSummary.FieldByName('Available').AsInteger - 1;
      qryBandSummary.Post;
    end;

    if qryBandSummary.Locate('DeptColumnName',sSummaryToDept,[loCaseInsensitive]) then
    begin
      qryBandSummary.Edit;
      qryBandSummary.FieldByName('Available').AsInteger := qryBandSummary.FieldByName('Available').AsInteger + 1;
      qryBandSummary.Post;
    end;

    datMoved.Insert;
    datMoved.FieldByName('EmployeeID').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    datMoved.FieldByName('FullName').AsString := sFullName;
    datMoved.FieldByName('FromDept').AsString := sFromDept;
    datMoved.FieldByName('ToDept').AsString := sToDept;
    datMoved.FieldByName('OriginalDept').AsString := sOriginalDept;
    datMoved.FieldByName('OriginalRow').AsInteger := iOriginalRow;
    datMoved.Post;
  end;

  ResetHeadings;
  SetHeadings;
  BuildSchedule;
  BuildCrossTraining;
  ChangeBandCaption(sFromDept);
  ChangeBandCaption(sToDept);
end;

procedure TfrmShopStaffing.AddWorkload;
var
  I: Integer;
  TotalWorkload, TotalAvailable: integer;
begin
  TotalWorkload  := 0;
  TotalAvailable := 0;

  for I := 0 to tvSchedule.ColumnCount - 1 do
  begin
    if qrySummary.Locate('Department',tvSchedule.Columns[I].Caption,[]) then
    begin
      if tvSchedule.Columns[i].DataBinding.FieldName = 'DEPT02' then
        tvSchedule.Columns[I].Caption := 'Day '+qrySummary.FieldByName('Available').AsString
      else
      if tvSchedule.Columns[i].DataBinding.FieldName = 'DEPT03' then
        tvSchedule.Columns[I].Caption := 'Swing '+qrySummary.FieldByName('Available').AsString
      else
      if tvSchedule.Columns[i].DataBinding.FieldName = 'DEPT08' then
        tvSchedule.Columns[I].Caption := 'Day '+qrySummary.FieldByName('Available').AsString
      else
      if tvSchedule.Columns[i].DataBinding.FieldName = 'DEPT09' then
        tvSchedule.Columns[I].Caption := 'Swing '+qrySummary.FieldByName('Available').AsString
      else
      if tvSchedule.Columns[i].DataBinding.FieldName = 'DEPT11' then
        tvSchedule.Columns[I].Caption := 'Day '+qrySummary.FieldByName('Available').AsString
      else
      if tvSchedule.Columns[i].DataBinding.FieldName = 'DEPT12' then
        tvSchedule.Columns[I].Caption := 'Swing '+qrySummary.FieldByName('Available').AsString
      else
      if tvSchedule.Columns[i].DataBinding.FieldName = 'DEPT13' then
        tvSchedule.Columns[I].Caption := 'Day '+qrySummary.FieldByName('Available').AsString
      else
      if tvSchedule.Columns[i].DataBinding.FieldName = 'DEPT14' then
        tvSchedule.Columns[I].Caption := 'Swing '+qrySummary.FieldByName('Available').AsString
      else
        tvSchedule.Columns[I].Caption := 'Available '+qrySummary.FieldByName('Available').AsString;

        if not((tvSchedule.Columns[i].DataBinding.FieldName = 'DEPT03') or
            (tvSchedule.Columns[i].DataBinding.FieldName = 'DEPT09') or
             (tvSchedule.Columns[i].DataBinding.FieldName = 'DEPT12') or
              (tvSchedule.Columns[i].DataBinding.FieldName = 'DEPT14')) then
        begin
          if qryBandSummary.Locate('Department',tvSchedule.Columns[I].Position.Band.Caption,[]) then
          begin
            tvSchedule.Columns[I].Position.Band.Caption :=
              tvSchedule.Columns[I].Position.Band.Caption+' '+qryBandSummary.FieldByName('Diff').AsString;
            tvSchedule.Columns[I].Position.Band.Caption :=
             tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qrySummary.FieldByName('WorkLoad').AsString;
          end;
        end;
    end;
  end;

  qrySummary.First;
  while not qrySummary.eof do
  begin
    if qrySummary.FieldByName('IncludeInAvailable').AsInteger = 1 then
    begin
      TotalWorkload := TotalWorkload + qrySummary.FieldByName('WorkLoad').AsInteger;
      TotalAvailable := TotalAvailable + qrySummary.FieldByName('Available').AsInteger;
    end;
    qrySummary.Next;
  end;

  lbTotalWorkload.Caption := IntToStr(TotalWorkload);
  lbTotalAvailable.Caption := IntToStr(TotalAvailable);
end;

procedure TfrmShopStaffing.btnCallInClick(Sender: TObject);
begin
  inherited;
  CallIn(sEmployeeID, sEmployeeName);
end;

procedure TfrmShopStaffing.btnCancelTimeOffClick(Sender: TObject);
begin
  inherited;
  CancelTimeOff(sEmployeeID, sEmployeeName);
end;

procedure TfrmShopStaffing.btnPartialClick(Sender: TObject);
begin
  inherited;
  Partial(sEmployeeID,sEmployeeName);
end;

procedure TfrmShopStaffing.btnPrintClick(Sender: TObject);
begin
  inherited;
  dxPrinter.Preview();
end;

procedure TfrmShopStaffing.btnSkillsClick(Sender: TObject);
var
  frmEmployeeSkillMatrix: TfrmEmployeeSkillMatrix;
begin
  inherited;
  frmEmployeeSkillMatrix := TfrmEmployeeSkillMatrix.Create(Self);
  try
    frmEmployeeSkillMatrix.ShowModal;
 finally
    frmEmployeeSkillMatrix.Release;
    RefreshData;
  end;
end;

procedure TfrmShopStaffing.BuildCrossTraining;
begin
  qryCrossTraining.DisableControls;
  qryCrossTraining.Close;
  qryCrossTraining.ParamByName('PTODate').AsString := dtSchedule.EditText;
  qryCrossTraining.Open;
  qryCrossTraining.EnableControls;
end;

procedure TfrmShopStaffing.BuildSchedule;
begin
  mreport.DisableControls;
  qryEmployees.DisableControls;

  mReport.Close;
  mReport.Open;
  qryEmployees.First;
  while not qryEmployees.eof do
  begin
    if mReport.Locate('Row',qryEmployees.FieldByName('Row').AsInteger,[]) then
    begin
      mReport.Edit;
    end
    else
    begin
      mReport.Insert;
      mReport.FieldByName('Row') .AsInteger := qryEmployees.FieldByName('Row').AsInteger;
    end;

    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept01' then
    begin
      mReport.FieldByName('Dept01').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID01').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept02' then
    begin
      mReport.FieldByName('Dept02').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID02').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept03' then
    begin
      mReport.FieldByName('Dept03').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID03').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept04' then
    begin
      mReport.FieldByName('Dept04').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID04').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept05' then
    begin
      mReport.FieldByName('Dept05').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID05').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept06' then
    begin
      mReport.FieldByName('Dept06').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID06').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept07' then
    begin
      mReport.FieldByName('Dept07').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID07').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept08' then
    begin
      mReport.FieldByName('Dept08').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID08').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept09' then
    begin
      mReport.FieldByName('Dept09').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID09').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept10' then
    begin
      mReport.FieldByName('Dept10').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID10').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept11' then
    begin
      mReport.FieldByName('Dept11').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID11').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept12' then
    begin
      mReport.FieldByName('Dept12').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID12').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept13' then
    begin
      mReport.FieldByName('Dept13').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID13').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept14' then
    begin
      mReport.FieldByName('Dept14').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID14').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept15' then
    begin
      mReport.FieldByName('Dept15').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID15').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end
    else
    if qryEmployees.FieldByName('DeptColumnName').AsString = 'Dept16' then
    begin
      mReport.FieldByName('Dept16').AsString := qryEmployees.FieldByName('FullName').AsString;
      mReport.FieldByName('EmpID16').AsInteger := qryEmployees.FieldByName('EmployeeID').AsInteger;
    end;

    mReport.Post;
    qryEmployees.Next;
  end;

  AddFinalRow;
  AddWorkLoad;
  mReport.EnableControls;
  qryEmployees.EnableControls;
end;

procedure TfrmShopStaffing.CallIn(const aEmployeeID, aEmployeeName: String);
var
  msg: String;
begin
  inherited;
  if Length(aEmployeeName) > 0 then
  begin
    msg := 'Call in for <name> on <date>?';
    msg := StringReplace(msg,'<name>',aEmployeeName,[]);
    msg := StringReplace(msg,'<date>',DateToStr(dtSchedule.Date),[]);

    if (MessageDlg(msg, mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      Screen.Cursor := crSQLWait;
      try
        updCallIns.ParamByName('EmployeeID').Value := aEmployeeID;
        updCallIns.ParamByName('PTODate').Value := dtSchedule.Date;
        updCallIns.Execute;
        RefreshData;
      finally
        Screen.Cursor := crDefault;
      end;
    end;
  end
  else
  begin
    MessageDlg('Please select an Employee.', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmShopStaffing.CancelCallIn(const aEmployeeID, aEmployeeName: String);
var
  msg: String;
begin
  inherited;
  if Length(aEmployeeName) > 0 then
  begin
    msg := 'Cancel Call In for <name> on <date>?';
    msg := StringReplace(msg,'<name>',aEmployeeName,[]);
    msg := StringReplace(msg,'<date>',DateToStr(dtSchedule.Date),[]);
    if (MessageDlg(msg, mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      Screen.Cursor := crSQLWait;
      try
        delCallin.ParamByName('EmployeeID').Value := aEmployeeID;
        delCallin.ParamByName('PTODate').Value := dtSchedule.Date;
        delCallin.Execute;
        RefreshData;
      finally
        Screen.Cursor := crDefault;
      end;
    end;
  end;
end;

procedure TfrmShopStaffing.CancelCallin1Click(Sender: TObject);
begin
  inherited;
  CancelCallIn(sEmployeeID, sEmployeeName);
end;

procedure TfrmShopStaffing.CancelTimeOff(const aEmployeeID,
  aEmployeeName: String);
var
  msg: String;
begin
  inherited;
  if Length(aEmployeeName) > 0 then
  begin
    msg := 'Cancel Time Off for <name> on <date>?';
    msg := StringReplace(msg,'<name>',aEmployeeName,[]);
    msg := StringReplace(msg,'<date>',DateToStr(dtSchedule.Date),[]);

    if (MessageDlg(msg, mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      Screen.Cursor := crSQLWait;
      try
        updCancelTimeOff.ParamByName('EmployeeID').Value := aEmployeeID;
        updCancelTimeOff.ParamByName('PTODate').Value := dtSchedule.Date;
        updCancelTimeOff.ParamByName('UserID').Value := gasBinder.UserID;
        updCancelTimeOff.Execute;
        RefreshData;
      finally
        Screen.Cursor := crDefault;
      end;
    end;
  end
  else
  begin
    MessageDlg('Please select an Employee.', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmShopStaffing.ChangeBandCaption(const aDepartment: String);
var
  sDepartment: String;
begin
  sDepartment := aDepartment;
  if aDepartment = 'Dept03' then sDepartment := 'Dept02'
  else
  if aDepartment = 'Dept09' then sDepartment := 'Dept08'
  else
  if aDepartment = 'Dept12' then sDepartment := 'Dept11'
  else
  if aDepartment = 'Dept14' then sDepartment := 'Dept13'
  else
    sDepartment := sDepartment;

  for var I := 0 to tvSchedule.ColumnCount - 1 do
  begin
    if tvSchedule.Columns[i].DataBinding.FieldName = sDepartment then
    begin
      if qryBandSummary.Locate('DeptColumnName',sDepartment,[]) then
      begin
        if sDepartment = 'Dept01' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Engineering '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept02' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Milling '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept03' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Milling '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept04' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Face Frame '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept05' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Nailing '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept06' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Sanding '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept07' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Door '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept08' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Finishing '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept09' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Finishing '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept10' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Custom '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept11' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Final Assembly '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept12' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Final Assembly '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept13' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Storage '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept014' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Storage '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept15' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Work Order '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
        if sDepartment = 'Dept16' then
        begin
          tvSchedule.Columns[I].Position.Band.Caption :=
             'Molding '+qryBandSummary.FieldByName('Diff').AsString;
          tvSchedule.Columns[I].Position.Band.Caption :=
           tvSchedule.Columns[I].Position.Band.Caption +CHR(10)+' Workload '+qryBandSummary.FieldByName('WorkLoad').AsString;
        end;
      end;
    end;
  end;
end;

procedure TfrmShopStaffing.DelFromEmployees(const aFullName, aFromDept,
  aToDept: String);
var
  sFullName: String;
  iRow: integer;
  sFromDept, sDragFromDept, sToDept: String;
  sSummaryFromDept, sSummaryTODept: String;
begin
  inherited;

  if ContainsText(aToDept,'tvCross') then sDragFromDept := StringReplace(aToDept,'tvCross','',[]);
  if ContainsText(aToDept,'tvSchedule') then sDragFromDept := StringReplace(aToDept,'tvSchedule','',[]);

  sFromDept := StringReplace(aFromDept,'tvSchedule','',[]);

  sFullName := Copy(aFullName, Pos('-',aFullName)+1, Length(aFullName) - Pos('-',aFullName));

  qryEmployees.Filter := 'DeptColumnName = '+QuotedStr(sToDept);
  qryEmployees.Filtered := True;
  iRow := qryEmployees.RecordCount + 1;
  qryEmployees.Filtered := False;

  if datMoved.Locate('FullName',sFullName,[loCaseInsensitive]) then
  begin
    if qryEmployees.Locate('FullName',sFullName,[loCaseInsensitive]) then
    begin
      qryEmployees.Edit;
      sToDept := datMoved.FieldByName('OriginalDept').AsString;
      qryEmployees.FieldByName('DeptColumnName').AsString := datMoved.FieldByName('OriginalDept').AsString;
      qryEmployees.FieldByName('Row').AsInteger := datMoved.FieldByName('OriginalRow').AsInteger;
      qryEmployees.Post;
    end;

    if qrySummary.Locate('DeptColumnName',sFromDept,[loCaseInsensitive]) then
    begin
      qrySummary.Edit;
      qrySummary.FieldByName('Available').AsInteger := qrySummary.FieldByName('Available').AsInteger - 1;
      qrySummary.Post;
    end;

    if qrySummary.Locate('DeptColumnName',sToDept,[loCaseInsensitive]) then
    begin
      qrySummary.Edit;
      qrySummary.FieldByName('Available').AsInteger := qrySummary.FieldByName('Available').AsInteger + 1;
      qrySummary.Post;
    end;

    if sFromDept = 'Dept03' then sSummaryFromDept := 'Dept02'
    else
    if sFromDept = 'Dept09' then sSummaryFromDept := 'Dept08'
    else
    if sFromDept = 'Dept12' then sSummaryFromDept := 'Dept11'
    else
    if sFromDept = 'Dept14' then sSummaryFromDept := 'Dept13'
    else
      sSummaryFromDept := sFromDept;

    if sToDept = 'Dept03' then sSummaryToDept := 'Dept02'
    else
    if sToDept = 'Dept09' then sSummaryToDept := 'Dept08'
    else
    if sToDept = 'Dept12' then sSummaryToDept := 'Dept11'
    else
    if sToDept = 'Dept14' then sSummaryToDept := 'Dept13'
    else
      sSummaryToDept := sToDept;

    if qryBandSummary.Locate('DeptColumnName',sSummaryFromDept,[loCaseInsensitive]) then
    begin
      qryBandSummary.Edit;
      qryBandSummary.FieldByName('Available').AsInteger := qryBandSummary.FieldByName('Available').AsInteger - 1;
      qryBandSummary.Post;
    end;

    if qryBandSummary.Locate('DeptColumnName',sSummaryToDept,[loCaseInsensitive]) then
    begin
      qryBandSummary.Edit;
      qryBandSummary.FieldByName('Available').AsInteger := qrySummary.FieldByName('Available').AsInteger + 1;
      qryBandSummary.Post;
    end;

    datMoved.Delete;
  end;

  ResetHeadings;
  SetHeadings;

  BuildSchedule;
  BuildCrossTraining;
  ChangeBandCaption(sFromDept);
  ChangeBandCaption(sToDept);
end;

procedure TfrmShopStaffing.dtSchedulePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  RefreshData;
end;

procedure TfrmShopStaffing.dtSchedulePropertiesInitPopup(Sender: TObject);
begin
  inherited;
  mReport.Close;
  qryCrossTraining.Close;
end;

procedure TfrmShopStaffing.EmployeePTO1Click(Sender: TObject);
var
  frmEmployeePTO: TfrmEmployeePTO;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmEmployeePTO := TfrmEmployeePTO.Create(Self);
  try
    frmEmployeePTO.ShowModal;
  finally
    frmEmployeePTO.Release;
    Screen.Cursor := crDefault;
  end;
  RefreshData;
end;

procedure TfrmShopStaffing.FindStaff(const aNeed, aFrom: String);
begin
end;

procedure TfrmShopStaffing.FormCreate(Sender: TObject);
begin
  FormRev := '2.2r';
  inherited;
  FAlternateBandCaption := TStringList.Create;
end;

procedure TfrmShopStaffing.FormDestroy(Sender: TObject);
begin
  inherited;
  FEmployeeCount.Free;
  FAlternateBandCaption.Free;
end;

procedure TfrmShopStaffing.FormShow(Sender: TObject);
begin
  inherited;
  SaveHeadings;
  dtSchedule.Date := Date;

  RefreshData;

  btnCallIn.Enabled := False;
  EmployeePTO1.Enabled := False;
  btnCancelTimeOff.Enabled := False;
  btnPartial.Enabled := False;

  qryUser.Close;
  qryUser.ParamByName('UserID').AsString := gasBinder.UserID;
  qryUser.Open;
  if qryUser.RecordCount = 1 then
  begin
    bAllowPTO := qryUser.FieldByName('AllowPTO').AsBoolean = True;
  end;
  qryUser.Close;

  dtSchedule.SetFocus;
end;

procedure TfrmShopStaffing.Partial(const aEmployeeID, aEmployeeName: String);
var
  frmPartial: TfrmPartial;
begin
  inherited;
  frmPartial := TfrmPartial.Create(Self);
  try
    frmPartial.EmployeeID := StrToIntDef(sEmployeeID,0);
    frmPartial.UserID := gasBinder.UserID;
    frmPartial.ShowModal;
  finally
    frmPartial.Release;
    RefreshData;
  end;
end;

procedure TfrmShopStaffing.qryBandSummaryCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Diff').AsInteger :=
    DataSet.FieldByName('Available').AsInteger - DataSet.FieldByName('WorkLoad').AsInteger;
end;

procedure TfrmShopStaffing.qrySummaryCalcFields(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('Diff').AsInteger :=
    DataSet.FieldByName('Available').AsInteger - DataSet.FieldByName('WorkLoad').AsInteger;
end;

procedure TfrmShopStaffing.RefreshData;
begin
  ResetHeadings;
  SetHeadings;

  datCrossTrained.DisableControls;
  qrySummary.DisableControls;

  qrySummary.Close;
  qrySummary.ParamByName('PTODate').AsString := dtSchedule.EditText;
  qrySummary.Open;

  qryBandSummary.Close;
  qryBandSummary.ParamByName('PTODate').AsString := dtSchedule.EditText;
  qryBandSummary.Open;

  qryEmployees.Close;
  qryEmployees.ParamByName('PTODate').AsString := dtSchedule.EditText;
  qryEmployees.Open();

  datMoved.Close;
  datMoved.Open;

  datCrossTrained.Close;
  datCrossTrained.Open();

  qryWorkLoadBodies.Close;
  qryWorkLoadBodies.ParamByName('Date').AsString := dtSchedule.EditText;
  qryWorkLoadBodies.Open();
  if qryWorkLoadBodies.RecordCount = 1 then
  begin
    lbAdjustedTeamMembers.Caption := IntToStr(Round(qryWorkLoadBodies.FieldByName('AdjustedTeamMembers').AsFloat));
    if qryWorkLoadBodies.FieldByName('AdjustedTeamMembers').AsFloat <> 0 then
    begin
      lbAdjustedTeamMembers.Visible := True;
      lbTotalWorkload.Visible := False;
    end
    else
    begin
      lbAdjustedTeamMembers.Visible := False;
      lbTotalWorkload.Visible := True;
    end;
  end;
  qryWorkLoadBodies.Close;

  BuildSchedule;
  BuildCrossTraining;

  qrySummary.EnableControls;
  datCrossTrained.EnableControls;
end;

procedure TfrmShopStaffing.ResetHeadings;
var
  I: integer;
begin
  tvSchedule.BeginUpdate();
  for I := 0 to tvSchedule.ColumnCount - 1 do
  begin
    if tvSchedule.Columns[I].Visible then
      tvSchedule.Columns[I].Caption := tvSchedule.Columns[I].AlternateCaption;
  end;

  for I := 0 to tvSchedule.Bands.Count - 1 do
  begin
    if tvSchedule.Columns[I].Visible then
      tvSchedule.Bands[I].Caption := FAlternateBandCaption.Strings[I];
  end;
  tvSchedule.EndUpdate;
end;

procedure TfrmShopStaffing.SaveHeadings;
var
  I: integer;
begin
  FAlternateBandCaption.Clear;

  tvSchedule.BeginUpdate();
  for I := 0 to tvSchedule.ColumnCount - 1 do
  begin
    if tvSchedule.Columns[I].Visible then
      tvSchedule.Columns[I].AlternateCaption := tvSchedule.Columns[I].Caption;
  end;

  for I := 0 to tvSchedule.Bands.Count - 1 do
  begin
    FAlternateBandCaption.Append(tvSchedule.Bands[I].Caption);
  end;
  tvSchedule.EndUpdate;
end;

procedure TfrmShopStaffing.SetHeadings;
var
  SubDeptNo: String;
  I: Integer;
begin
  qryDepartments.DisableControls;
  qryDepartments.Close;
  qryDepartments.Open;
  qryDepartments.First;

  tvSchedule.BeginUpdate();

  for I := 0 to tvSchedule.ColumnCount - 1 do
  begin
    if tvSchedule.Columns[I].Visible then
    begin
      tvSchedule.Columns[I].AlternateCaption := tvSchedule.Columns[I].Caption;
      SubDeptNo := Copy(tvSchedule.Columns[I].Caption,5,2);

      if ContainsText(tvSchedule.Columns[I].Caption,'Dept')then
      begin
        tvSchedule.Columns[I].Caption := qryDepartments.FieldByName('Department').AsString;
        qryDepartments.Next;
      end;
    end;
  end;
  qryDepartments.Close;
  qryDepartments.EnableControls;
  tvSchedule.EndUpdate;
end;

procedure TfrmShopStaffing.tvCrossCROS01StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue, sDept, sFullName: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if Length(cellValue) > 0 then
  begin
    sDept := Copy(cellValue,1,2);
    sFullName := Copy(cellValue, Pos('-',cellValue)+1, Length(cellValue) - Pos('-',cellValue));
    if datMoved.Locate('FullName',sFullName,[]) then
    begin
      AStyle := dmShopStaffing.styMoved;
    end;
  end;
end;

procedure TfrmShopStaffing.tvCrossDragDrop(Sender, Source: TObject; X,
  Y: Integer);
var
  SourceView : TcxCustomGridView;
  AHitTest: TcxCustomGridHitTest;
  sNeedDept: String;
begin
  inherited;
  AHitTest := TcxGridSite(Sender).ViewInfo.GetHitTest(X, Y);
  sNeedDept := VarToStr(TcxGridRecordCellHitTest(AHitTest).Item.Name);

  with Source as TcxDragCellControlObject do
  begin
    SourceView := (Control as TcxGridSite).GridView;
    DelFromEmployees(SourceView.DataController.DisplayTexts[DragRecord, DragItem], FColumnName, sNeedDept);
    AddFinalRow;
  end;
end;

procedure TfrmShopStaffing.tvCrossDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  inherited;
  Accept := (Source is TcxDragCellControlObject);
end;

procedure TfrmShopStaffing.tvCrossMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  ClickPoint := Point(X, Y);
end;

procedure TfrmShopStaffing.tvCrossStartDrag(Sender: TObject; var DragObject: TDragObject);
var
  AHitTest: TcxCustomGridHitTest;
begin
  inherited;
  // To determine over which area the cursor is positioned when drag-and-drop is started
  AHitTest := (Sender as TcxGridSite).GridView.ViewInfo.GetHitTest(ClickPoint);

  if AHitTest.HitTestCode = htCell then // Record is being dragged
  begin
    // Creating a custom Drag Object
    DragObject := TcxDragCellControlObject.Create(Sender as TControl);
    with (DragObject as TcxDragCellControlObject) do
    begin
      DragRecord := TcxGridRecordCellHitTest(AHitTest).GridRecord.RecordIndex;  // Drag record index
      DragItem := TcxGridRecordCellHitTest(AHitTest).Item.Index;  // Drag item index
      FColumnName := TcxGridRecordCellHitTest(AHitTest).Item.Name;
    end;
  end;
end;

procedure TfrmShopStaffing.tvScheduleCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBBandedColumn;
  AHitTest: TcxCustomGridHitTest;
  OnPTO, IsCallIn: boolean;
begin
  inherited;
  OnPTO := False;
  IsCallin := False;
  if not(bAllowPTO) then exit;

  iRecordID := tvSchedule.Controller.SelectedRecords[0].RecordIndex;

  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBBandedColumn;

    sEmployeeID := VarToStr(tvSchedule.DataController.GetValue(iRecordID, AColumn.Index+1));
    sEmployeeName := VarToStr(tvSchedule.DataController.GetValue(iRecordID, AColumn.Index));

    if qryEmployees.Locate('EmployeeID',sEmployeeID,[]) then
    begin
      IsCallIn := qryEmployees.FieldByName('CallIn').AsBoolean;
      OnPTO := not(qryEmployees.FieldByName('PTODate').IsNull);
    end;

    btnCallIn.Caption := 'Call In';
    btnCallin.Enabled := False;
    btnCancelTimeOff.Caption := 'Cancel Time Off';
    btnCancelTimeOff.Enabled := False;
    btnPartial.Enabled := False;

    if not(IsCallin) and not(OnPTO) then
    begin
      btnCallIn.Caption := 'Call In '+sEmployeeName;
      btnCallin.Enabled := True;
      btnPartial.Caption := 'Partial '+sEmployeeName;
      btnPartial.Enabled := True;
    end;

    if OnPTO or IsCallin then
    begin
      btnCancelTimeOff.Caption := 'Cancel Time Off '+sEmployeeName;
      btnCancelTimeOff.Enabled := True;
    end;
  end;
end;

procedure TfrmShopStaffing.tvScheduleCustomDrawBandHeader(Sender: TcxGridBandedTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridBandHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  AViewInfo.MultiLinePainting := True;
end;

procedure TfrmShopStaffing.tvScheduleDEPT01StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  EmpColumn: TcxCustomGridTableItem;
  sEmployeeID, sColName, sCellValue : String;
  sHire, sTerm, sPTO, sCallIn, sPart, sLOA: String;
begin
  inherited;
  sColName := StringReplace(AItem.Name,'tvScheduleDept','EmpID',[]);
  EmpColumn := (Sender as TcxGridDBBandedTableView).GetColumnByFieldName(sColName);

  scellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (sCellValue = '1') or (sCellValue = '2') or (sCellValue = '3') or
      (sCellValue = '4') or (sCellValue = '5') or (sCellValue = '6') or
       (sCellValue = '7') or (sCellValue = '8') or (sCellValue = '9') or
        (sCellValue = '10') or (sCellValue = '11') or (sCellValue = '12') or
         (sCellValue = '13') or (sCellValue = '14') or (sCellValue = '15') or (sCellValue = '16') then
  begin
    AStyle := dmShopStaffing.styFinalRow;
    exit;
  end;


  if (EmpColumn <> nil) then
  begin
    sEmployeeID := VarToStr(ARecord.Values[EmpColumn.Index]);
    if qryEmployees.Locate('EmployeeID',sEmployeeID,[]) then
    begin
      sHire   := qryEmployees.FieldByName('HireDate').AsString;
      sTerm   := qryEmployees.FieldByName('TermDate').AsString;
      sPTO    := qryEmployees.FieldByName('PTODate').AsString;
      sCallIn := qryEmployees.FieldByName('CallIn').AsString;
      sPart   := qryEmployees.FieldByName('Partial').AsString;
      sLOA    := qryEmployees.FieldByName('LOA').AsString;

      if Length(sHire) > 0 then aStyle := dmShopStaffing.styHire
      else
      if Length(sTerm) > 0 then aStyle := dmShopStaffing.styTerm
      else
      if sPart = 'True' then aStyle := dmShopStaffing.styPartial
      else
      if sCallIn = 'True' then aStyle := dmShopStaffing.styCallIn
      else
      if sLOA = 'True' then aStyle := dmShopStaffing.styLOA
      else
      if Length(sPTO) > 0 then aStyle := dmShopStaffing.styPTO;
    end;
  end;
end;

procedure TfrmShopStaffing.tvScheduleDragDrop(Sender, Source: TObject; X, Y: Integer);
var
  SourceView : TcxCustomGridView;
  AHitTest: TcxCustomGridHitTest;
  sNeedDept: String;
begin
  inherited;
  AHitTest := TcxGridSite(Sender).ViewInfo.GetHitTest(X, Y);
  sNeedDept := VarToStr(TcxGridRecordCellHitTest(AHitTest).Item.Name);

  with Source as TcxDragCellControlObject do
  begin
    SourceView := (Control as TcxGridSite).GridView;
    AddToEmployees(SourceView.DataController.DisplayTexts[DragRecord, DragItem], FColumnName, sNeedDept);
    AddFinalRow;
  end;
end;

procedure TfrmShopStaffing.tvScheduleDragOver(Sender, Source: TObject; X, Y: Integer;
  State: TDragState; var Accept: Boolean);
begin
  inherited;
  Accept := (Source is TcxDragCellControlObject);
end;

procedure TfrmShopStaffing.tvScheduleMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  ClickPoint := Point(X, Y);
end;

procedure TfrmShopStaffing.tvScheduleStartDrag(Sender: TObject;
  var DragObject: TDragObject);
var
  AHitTest: TcxCustomGridHitTest;
begin
  inherited;
  // To determine over which area the cursor is positioned when drag-and-drop is started
  AHitTest := (Sender as TcxGridSite).GridView.ViewInfo.GetHitTest(ClickPoint);

  if AHitTest.HitTestCode = htCell then // Record is being dragged
  begin
    // Creating a custom Drag Object
    DragObject := TcxDragCellControlObject.Create(Sender as TControl);
    with (DragObject as TcxDragCellControlObject) do
    begin
      DragRecord := TcxGridRecordCellHitTest(AHitTest).GridRecord.RecordIndex;  // Drag record index
      DragItem := TcxGridRecordCellHitTest(AHitTest).Item.Index;  // Drag item index
      FColumnName := TcxGridRecordCellHitTest(AHitTest).Item.Name;
    end;
  end;
end;

end.
