unit ufrmSalesOpenTasks;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ToolWin, ComCtrls, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics, System.UITypes,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, ADODB, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit, cxCalendar,
  ImgList, PCTExpandAll, PCTCollapseAll, cxContainer, cxMaskEdit,
  cxDropDownEdit, cxMemo, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, dxBarBuiltInMenu,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  System.ImageList, Vcl.AppEvnts, udmSalesOpenTasks, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmSalesOpenTasks = class(TPCTSecureForm)
    gvSalesOpenTasks: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxStyle1: TcxStyle;
    dsSalesOpenTasks: TDataSource;
    imgLstButtonGlyphs: TImageList;
    gvSalesOpenTasksID: TcxGridDBColumn;
    gvSalesOpenTasksJobNum: TcxGridDBColumn;
    gvSalesOpenTasksPart: TcxGridDBColumn;
    gvSalesOpenTasksJob_Name: TcxGridDBColumn;
    gvSalesOpenTasksSales_Initial: TcxGridDBColumn;
    gvSalesOpenTasksScheduledDate: TcxGridDBColumn;
    gvSalesOpenTasksShipped: TcxGridDBColumn;
    gvSalesOpenTasksActivity: TcxGridDBColumn;
    gvSalesOpenTasksComments: TcxGridDBColumn;
    cxStylebrown: TcxStyle;
    cxStyleblue: TcxStyle;
    cxStyleyellow: TcxStyle;
    cxStylered: TcxStyle;
    cxStyleorange: TcxStyle;
    dsSearch: TDataSource;
    gvSalesOpenTasksKeyField: TcxGridDBColumn;
    gvSalesOpenTasksClosed_by_Delivery: TcxGridDBColumn;
    gvSalesOpenTasksInstallScorecardDate: TcxGridDBColumn;
    gvSalesOpenTasksPunch_Inst_CompleteDate: TcxGridDBColumn;
    gvSalesOpenTasksworkordercompletedate: TcxGridDBColumn;
    gvSalesOpenTasksType: TcxGridDBColumn;
    gvSalesOpenTasksComplete: TcxGridDBColumn;
    gvSalesOpenTasksMissing_Items: TcxGridDBColumn;
    gvSalesOpenTasksMissing_Comments: TcxGridDBColumn;
    gvSalesOpenTasksMissing_Reasons: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    dxComponentPrinter2: TdxComponentPrinter;
    dxGridReportLink1: TdxGridReportLink;
    qrySalesOpenTasks: TFDQuery;
    qrySearch: TFDQuery;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    PCTPrint2: TPCTPrint;
    cbSalesInitial: TcxComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure LoadData;
    procedure cbSalesInitialPropertiesChange(Sender: TObject);
    procedure dxComponentPrinter1BeforePreview(Sender: TObject;
      AReportLink: TBasedxReportLink);
    procedure gvSalesOpenTasksActivityStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvSalesOpenTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvSalesOpenTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    dmSalesOpenTasks : TdmSalesOpenTasks;
    { Private declarations }
  public
    { Public declarations }
    constructor Create(AOnwer: TComponent); override;
  end;

var
  frmSalesOpenTasks: TfrmSalesOpenTasks;

implementation

{$R *.dfm}

procedure TfrmSalesOpenTasks.cbSalesInitialPropertiesChange(
  Sender: TObject);
begin
  inherited;
  LoadData;
  Toolbar1.SetFocus;
end;

constructor TfrmSalesOpenTasks.Create(AOnwer: TComponent);
begin
  inherited;
  dmSalesOpenTasks := TdmSalesOpenTasks.Create(Self);
end;

procedure TfrmSalesOpenTasks.dxComponentPrinter1BeforePreview(
  Sender: TObject; AReportLink: TBasedxReportLink);
begin
  inherited;
  dxcomponentprinter1link1.PrinterPage.PageFooter.CenterTitle.Text := DateTimeToStr(Now);
end;

procedure TfrmSalesOpenTasks.FormCreate(Sender: TObject);
begin
  FormRev := '2.0c';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmSalesOpenTasks.FormShow(Sender: TObject);
begin
  inherited;
  cbSalesInitial.Properties.Items.Add('ALL SALES');
  with qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT Distinct SalesRep FROM SalesReps WHERE IsSalesPerson = 1 ');
    Open;
    First;
    while not Eof do begin
      cbSalesInitial.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;
  end;
  //set to all sales by default (figure it out)
//  cbSalesInitial.SetFocus;
  //LoadData;
end;

procedure TfrmSalesOpenTasks.gvSalesOpenTasksActivityStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvSalesOpenTasksActivity.Index]) = 'Delivery' then AStyle := cxStyleyellow;
  if (ARecord.Values[gvSalesOpenTasksActivity.Index]) = 'Install' then AStyle := cxStyleblue;
  if (ARecord.Values[gvSalesOpenTasksActivity.Index]) = 'Punchlist' then AStyle := cxStylered;
  if (ARecord.Values[gvSalesOpenTasksActivity.Index]) = 'Workorder' then AStyle := cxStylebrown;
  if (ARecord.Values[gvSalesOpenTasksActivity.Index]) = 'Touch-Up and Detail' then AStyle := cxStyleorange;
end;

procedure TfrmSalesOpenTasks.gvSalesOpenTasksCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmSalesOpenTasks.gvSalesOpenTasksEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmSalesOpenTasks.LoadData;
begin
  if cbSalesInitial.Text = 'ALL SALES' then 
  begin
  with qrySalesOpenTasks do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT *, (CAST(Jobnum AS VarChar(10)) + CAST(Part AS VarChar(10)) + Activity) as KeyField ');
    sql.Add('FROM Sales_OpenTasks_View WHERE Sales_Initial IN(''ADMIN'',''AT'',''BILL'',''DS'',''EB'',''JJ'',''NS'',''RS'',''SG'',''SY'',''TD'',''TS'') ');
    Open;
  end;

  end
  else begin
  with qrySalesOpenTasks do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT *, (CAST(Jobnum AS VarChar(10)) + CAST(Part AS VarChar(10)) + Activity) as KeyField ');
    sql.Add('FROM Sales_OpenTasks_View WHERE Sales_Initial LIKE '''+cbSalesInitial.Text+''' ');
    Open;
  end;
  end;
  PCTExpandAll1.Click;
  dxcomponentprinter1link1.PrinterPage.PageHeader.CenterTitle.Text := 'Sales Open Tasks for: ' + cbSalesInitial.text;
//  dxcomponentprinter1link1.Print.showdialog := false;
end;

end.
