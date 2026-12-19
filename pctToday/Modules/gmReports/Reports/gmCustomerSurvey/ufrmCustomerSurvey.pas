unit ufrmCustomerSurvey;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,

  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCurrencyEdit, cxHyperLinkEdit, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, ToolWin, PCTResetGrid, PCTRefreshButton, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, cxGridExportLink, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts;

type
  TfrmCustomerSurvey = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton4: TToolButton;
    ToolButton3: TToolButton;
    cxGrid1: TcxGrid;
    gvSurveys: TcxGridDBTableView;
    gvSurveysJobNum: TcxGridDBColumn;
    gvSurveysPart: TcxGridDBColumn;
    gvSurveysSales_Class: TcxGridDBColumn;
    gvSurveysJob_Name: TcxGridDBColumn;
    gvSurveysJob_Location: TcxGridDBColumn;
    gvSurveysSales_Initial: TcxGridDBColumn;
    gvSurveysteam: TcxGridDBColumn;
    gvSurveysFinalized_Sales_Amount: TcxGridDBColumn;
    gvSurveysLF_Size_Final: TcxGridDBColumn;
    gvSurveysMailedDate: TcxGridDBColumn;
    gvSurveysScore: TcxGridDBColumn;
    gvSurveysJobID: TcxGridDBColumn;
    gvSurveysSurveyID: TcxGridDBColumn;
    Level1: TcxGridLevel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    gvSurveysFormLink: TcxGridDBColumn;
    btnExport: TToolButton;
    SaveDialog1: TSaveDialog;
    gvSurveysDepartment: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvSurveysCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvSurveysFormLinkPropertiesStartClick(Sender: TObject);
    procedure gvSurveysEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnExportClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
  private
    { Private declarations }
        sHyperLinkPrefix: String;
  public
    { Public declarations }
  end;

var
  frmCustomerSurvey: TfrmCustomerSurvey;

implementation
uses udmCustomerSurvey, uGridOperations, ugasBinder, pctUserClass, ufrmAbout, uAssocExec;

{$R *.dfm}

procedure TfrmCustomerSurvey.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxgrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmCustomerSurvey.FormCreate(Sender: TObject);
begin
  FormRev := '1.0d';
  inherited;
  WindowState := wsMaximized;
end;

procedure TfrmCustomerSurvey.FormShow(Sender: TObject);
begin
  inherited;

  with dmCustomerSurvey.qryCustomerSurvey do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM SurveyView');
    Open;
  end;
  SaveGridToRegistry(TcxCustomGridTableView(Level1.GridView));
end;

procedure TfrmCustomerSurvey.gvSurveysCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;


procedure TfrmCustomerSurvey.gvSurveysEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
   AAllow := False;
  if AItem = gvSurveysFormLink then AAllow := True;

end;

procedure TfrmCustomerSurvey.gvSurveysFormLinkPropertiesStartClick(
  Sender: TObject);
var sSlsInit,sUserSlsInit,sDoc: ShortString;
    AssExec: TAssocExec;
    iRecordID : Integer;
begin
  inherited;

  with dmCustomerSurvey.qryExtraQry do begin
    sql.Clear;
    sql.Add('Select * from SalesReps where UserID = ''' + gasBinder.UserID + '''');
    Open;

    if FieldByName('SalesRep').AsString <> '' then // is user a salesman ?
      sUserSlsInit := FieldByName('SalesRep').AsString;
    sql.Clear;
    Close;

    // retrieve grid column values for record
//    iRecordID := gvSurveys.Controller.SelectedRecords[0].RecordIndex;
//    sDoc      := gvSurveys.DataController.GetValue(iRecordID, gvSurveysFormLink.Index);
//    sSlsInit  := gvSurveys.DataController.GetValue(iRecordID, gvSurveysSales_Initial.Index);

    sDoc     := gvSurveys.DataController.Values[gvSurveys.DataController.FocusedRecordIndex,
                gvSurveysFormLink.Index];
    sSlsInit := gvSurveys.DataController.Values[gvSurveys.DataController.FocusedRecordIndex,
                gvSurveysSales_Initial.Index];
                
    // if the record does not belong to the user, then disallow entry 
    if (sSlsInit = sUserSlsInit) OR (pctUser.SecLvl = 111)  then begin
      AssExec := TAssocExec.Create(Self);
      AssExec.FileName := sHyperLinkPrefix + sDoc;
      AssExec.Execute;
      FreeAndNil(AssExec);
    end
    else 
      MessageDlg('You can only view your'+#13+#10
              +'    assigned surveys.', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmCustomerSurvey.mitmAboutClick(Sender: TObject);
begin
  inherited;
  with frmAbout do begin

    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('');  //Description
    ShowModal;
end;
end;

end.
