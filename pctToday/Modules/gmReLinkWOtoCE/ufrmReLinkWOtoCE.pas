unit ufrmReLinkWOtoCE;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxMemo, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.UITypes;

type
  TfrmRelinkWOtoCE = class(TPCTSecureForm)
    tvReLinkWOtoCEGridFD: TcxGridDBTableView;
    lvReLinkWOtoCEGridFD: TcxGridLevel;
    grdReLinkWOtoCEGridFD: TcxGrid;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    SaveDialog1: TSaveDialog;
    qryMissing: TFDQuery;
    dsMissing: TDataSource;
    PopupMenu1: TPopupMenu;
    ExportToExcel1: TMenuItem;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    styRed: TcxStyle;
    PopupMenu2: TPopupMenu;
    MenuItem1: TMenuItem;
    PopupMenu3: TPopupMenu;
    MenuItem2: TMenuItem;
    updError: TFDCommand;
    qryWO: TFDQuery;
    dsWO: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    grdMiss: TcxGrid;
    tvMiss: TcxGridDBTableView;
    tvMissID: TcxGridDBColumn;
    tvMisswonum: TcxGridDBColumn;
    tvMisswoJobID: TcxGridDBColumn;
    tvMissjobnum: TcxGridDBColumn;
    tvMisspart: TcxGridDBColumn;
    tvMisswodescription: TcxGridDBColumn;
    tvMisswocomments: TcxGridDBColumn;
    tvMissworeasons: TcxGridDBColumn;
    tvMisswoclass: TcxGridDBColumn;
    tvMisswologgedin: TcxGridDBColumn;
    tvMissQty: TcxGridDBColumn;
    tvMissErrorCount: TcxGridDBColumn;
    tvMissWOErrorCount: TcxGridDBColumn;
    tvMisswoRegion: TcxGridDBColumn;
    lvMiss: TcxGridLevel;
    Splitter1: TSplitter;
    JvCaptionPanel2: TJvCaptionPanel;
    grdWO: TcxGrid;
    tvWO: TcxGridDBTableView;
    tvWOID: TcxGridDBColumn;
    tvWOwonum: TcxGridDBColumn;
    tvWOjobnum: TcxGridDBColumn;
    tvWOpart: TcxGridDBColumn;
    tvWOwoJobID: TcxGridDBColumn;
    tvWOwodescription: TcxGridDBColumn;
    tvWOwocomments: TcxGridDBColumn;
    tvWOworeasons: TcxGridDBColumn;
    tvWOwoclass: TcxGridDBColumn;
    tvWOwologgedin: TcxGridDBColumn;
    tvWOwoRegion: TcxGridDBColumn;
    lvWO: TcxGridLevel;
    Splitter2: TSplitter;
    qryErrors: TFDQuery;
    dsErrors: TDataSource;
    JvCaptionPanel3: TJvCaptionPanel;
    grdErrors: TcxGrid;
    tvErrors: TcxGridDBTableView;
    tvErrorsErrorID: TcxGridDBColumn;
    tvErrorsJobNum: TcxGridDBColumn;
    tvErrorsPart: TcxGridDBColumn;
    tvErrorsWONum: TcxGridDBColumn;
    tvErrorspcJobDataID: TcxGridDBColumn;
    tvErrorsLoginDate: TcxGridDBColumn;
    tvErrorsSubDeptCompleteDate: TcxGridDBColumn;
    tvErrorsSubDeptCompleteBy: TcxGridDBColumn;
    tvErrorsMainDept: TcxGridDBColumn;
    tvErrorsSubDept: TcxGridDBColumn;
    tvErrorsMainError: TcxGridDBColumn;
    tvErrorsLastChangeBy: TcxGridDBColumn;
    tvErrorsLastChangeDate: TcxGridDBColumn;
    tvErrorsQuantity: TcxGridDBColumn;
    tvErrorsErrorComments: TcxGridDBColumn;
    tvErrorswoRegion: TcxGridDBColumn;
    lvErrors: TcxGridLevel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvReLinkWOtoCEGridFDEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReLinkWOtoCEGridFDCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure ExportToExcel1Click(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure tvErrorsLoginDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMissEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvWODblClick(Sender: TObject);

  private
    procedure Link;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelinkWOtoCE: TfrmRelinkWOtoCE;

implementation

uses uGasBinder, uGridOperations, udmReLinkWOtoCE;

{$R *.dfm}

procedure TfrmRelinkWOtoCE.ExportToExcel1Click(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdMiss, False, True, True, 'xls');
  end;
end;

procedure TfrmRelinkWOtoCE.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;
end;

procedure TfrmRelinkWOtoCE.FormShow(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
begin
  inherited;
  qryMissing.Close;
  qryMissing.Open;

  qryWO.Close;
  qryWO.Open;

  qryErrors.Close;
  qryErrors.Open;

  tvMiss.DataController.Filter.BeginUpdate;
  try
    tvMiss.DataController.Filter.Root.Clear;
    AItemList := tvMiss.DataController.Filter.Root.AddItemList(fboAnd);
    AItemList.AddItem(tvMissWOErrorCount, foEqual, 0,'0');
    AItemList.AddItem(tvMissErrorCount, foNotEqual, 0,'0');
  finally
    tvMiss.DataController.Filter.Active := True;
    tvMiss.DataController.Filter.EndUpdate;
  end;

  tvErrors.DataController.Filter.BeginUpdate;
  try
    tvErrors.DataController.Filter.Root.Clear;
    tvErrors.DataController.Filter.Root.AddItem
          (tvErrorsWoNum, foEqual, '','');
  finally
    tvErrors.DataController.Filter.Active := True;
    tvErrors.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmRelinkWOtoCE.Link;
var
  iRecordID, FID, FNextID : integer;
  sErrorID, sWONum: String;
  FBookMark : TBookmark;
begin
  // get WO Num

  FBookMark := TcxGridDBTableView(grdMiss.ActiveView).DataController.DataSet.BookMark;

  iRecordID := tvWO.Controller.SelectedRecords[0].RecordIndex;
  sWoNum := VarToStr(tvWO.DataController.GetValue(iRecordID, tvWOWONum.Index));

  if tvErrors.Controller.SelectedRecordCount = 1 then
  begin
    iRecordID := tvErrors.Controller.SelectedRecords[0].RecordIndex;
    sErrorID := VarToStr(tvErrors.DataController.GetValue(iRecordID, tvErrorsErrorID.Index));

    iRecordID := tvMiss.Controller.SelectedRecords[0].RecordIndex;
    FID := StrToIntDef(VarToStr(tvMiss.DataController.GetValue(iRecordID, tvMissID.Index)),0);

    if (MessageDlg('Link WO # '+sWoNum+' to  Error '+sErrorID+' ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      updError.ParamByName('ErrorID').Value := sErrorID;
      updError.ParamByName('WONum').Value := sWONum;
      updError.Execute;

      tvMiss.Controller.GoToNext(False);
      iRecordID := tvMiss.Controller.SelectedRecords[0].RecordIndex;
      FNextID := StrToIntDef(VarToStr(tvMiss.DataController.GetValue(iRecordID, tvErrorsErrorID.Index)),0);

      qryErrors.Close;
      qryErrors.Open;

      qryMissing.Close;
      qryMissing.Open;

      TcxGridDBTableView(grdMiss.ActiveView).DataController.DataSet.BookMark := FBookMark;
      if tvMiss.DataController.Search.Locate(tvErrorsErrorID.Index, IntToStr(FID)) then
      begin
        if not(tvMiss.Controller.FocusedRow.IsData) then
        begin
          tvMiss.Controller.FocusedRow.Expand(false);
          tvMiss.Controller.GoToNext(False);
        end;
      end
      else
      if tvMiss.DataController.Search.Locate(tvErrorsErrorID.Index, IntToStr(FNextID)) then
      begin
        if not(tvMiss.Controller.FocusedRow.IsData) then
        begin
          tvMiss.Controller.FocusedRow.Expand(false);
          tvMiss.Controller.GoToNext(False);
        end;
      end
      else
      begin
        tvMiss.Controller.GoToNext(true);
        tvMiss.Controller.FocusedRow.Expand(false);
      end;
      tvMiss.Controller.MakeFocusedRecordVisible;
    end;
  end
  else
    MessageDlg('Select an Error record.', mtError, [mbOK], 0);

end;

procedure TfrmRelinkWOtoCE.MenuItem1Click(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdWO, False, True, True, 'xls');
  end;
end;

procedure TfrmRelinkWOtoCE.MenuItem2Click(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdErrors, False, True, True, 'xls');
  end;
end;

procedure TfrmRelinkWOtoCE.tvErrorsLoginDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  iRecordID: integer;
  sWODate, sCEDate: String;
  dtWoDate, dtCEDate: TDateTime;
begin
  inherited;
  iRecordID := tvWO.Controller.SelectedRecords[0].RecordIndex;
  sWODate := VarToStr(tvWO.DataController.GetValue(iRecordID, tvWOwologgedin.Index));
  sCEDate := VarToStr(ARecord.Values[Aitem.Index]);

  dtWODate := StrToDate(sWODate);
  dtCEDate := StrToDate(sCEDate);

  if dtCEDate > dtWODate then AStyle := styRed;
end;

procedure TfrmRelinkWOtoCE.tvMissEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmRelinkWOtoCE.tvReLinkWOtoCEGridFDCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmRelinkWOtoCE.tvReLinkWOtoCEGridFDEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmRelinkWOtoCE.tvWODblClick(Sender: TObject);
begin
  inherited;
  Link;
end;

end.



