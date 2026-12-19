unit ufrmCabinetOptionsProgramDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList, PCTPrint,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB,
  Data.Win.ADODB, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxTextEdit, cxDBEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCurrencyEdit, cxDBLookupComboBox, Vcl.StdCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  PCTCollapseAll, PCTPrintPreview, PCTResetGrid, PCTRefreshButton, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTExpandAll, dxPScxDBEditorLnks, dxPSTextLnk, cxCheckBox, cxCalendar,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, frxClass, frxDBSet,
  frCoreClasses, cxGridExportLink, Vcl.Menus, cxButtons, System.StrUtils, cxMemo;

type
  TfrmCabinetOptionsProgramDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    pnlProjectInfo: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    dsProjectInfo: TDataSource;
    dsOptions: TDataSource;
    edtBuilderName: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    pnlOptins: TJvCaptionPanel;
    qryProjectInfo: TFDQuery;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    tvOptions: TcxGridDBTableView;
    lvOptions: TcxGridLevel;
    grdOptions: TcxGrid;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    PCTExpandAll1: TPCTExpandAll;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxLabel3: TcxLabel;
    edtProgramName: TcxDBTextEdit;
    qryOptions: TFDQuery;
    tvOptionsID: TcxGridDBColumn;
    tvOptionsProjectID: TcxGridDBColumn;
    tvOptionsProjectOptionsID: TcxGridDBColumn;
    tvOptionsOptionID: TcxGridDBColumn;
    tvOptionsOptionsMainCategory: TcxGridDBColumn;
    tvOptionsChoiceType: TcxGridDBColumn;
    tvOptionsGeneralCategory: TcxGridDBColumn;
    tvOptionsMainCategory: TcxGridDBColumn;
    tvOptionsOptionsSubCategory: TcxGridDBColumn;
    tvOptionsBuilderSubCategory: TcxGridDBColumn;
    tvOptionsOptionCode: TcxGridDBColumn;
    tvOptionsDescription: TcxGridDBColumn;
    tvOptionsHasQty: TcxGridDBColumn;
    tvOptionsHasLocation: TcxGridDBColumn;
    tvOptionsInActiveDate: TcxGridDBColumn;
    tvOptionsChoice1: TcxGridDBColumn;
    tvOptionsChoice2: TcxGridDBColumn;
    SaveDialog1: TSaveDialog;
    tvOptionsPrice: TcxGridDBColumn;
    tvOptionsUOM: TcxGridDBColumn;
    tvOptionsPricingDescription: TcxGridDBColumn;
    tvOptionsProjectRoom: TcxGridDBColumn;
    tvOptionsSortOrder: TcxGridDBColumn;
    btnOptionsProgramRules: TcxButton;
    tvOptionsChoice1Count: TcxGridDBColumn;
    tvOptionsChoice2Count: TcxGridDBColumn;
    tvOptionsOptionsSortOrder: TcxGridDBColumn;
    tvOptionsPRocessingNotes: TcxGridDBColumn;
    tvOptionsOptionFeatures: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvOptionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOptionsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvOptionsDblClick(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure btnOptionsProgramRulesClick(Sender: TObject);
    procedure tvOptionsOptionsMainCategoryGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvOptionsGeneralCategoryGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    FProjectID: integer;
    FUserID: String;
    procedure GetOptionsData;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCabinetOptionsProgramDEF: TfrmCabinetOptionsProgramDEF;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, ufrmOptionChoiceSelectionsDEF,
  uGridOperations, ufrmProjectOptionChoicesDEF, ufrmOptionsProgramRules;

procedure TfrmCabinetOptionsProgramDEF.btnOptionsProgramRulesClick(
  Sender: TObject);
var
  frmOptionsProgramRules: TfrmOptionsProgramRules;
begin
  inherited;
  frmOptionsProgramRules := TfrmOptionsProgramRules.Create(Self);
  try
    frmOptionsProgramRules.ProjectID := FProjectID;
    frmOptionsProgramRules.ShowModal;
  finally
    frmOptionsProgramRules.Release;
  end;
end;

procedure TfrmCabinetOptionsProgramDEF.FormShow(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open;

  SaveGridToRegistry(tvOptions);

  GetOptionsData;
  ToolBar1.SetFocus;
end;

procedure TfrmCabinetOptionsProgramDEF.GetOptionsData;
begin
  qryOptions.Close;
  qryOptions.ParamByName('ProjectID').AsInteger := FProjectID;
  qryOptions.Open;

  tvOptions.DataController.Groups.FullExpand
end;

procedure TfrmCabinetOptionsProgramDEF.ToolButton3Click(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdOptions, False, True, True, 'xls');
  end;
end;

procedure TfrmCabinetOptionsProgramDEF.tvOptionsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmCabinetOptionsProgramDEF.tvOptionsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sProjectID, sProjectOptionsID: String;
  frmProjectOptionChoicesDEF: TfrmProjectOptionChoicesDEF;
begin
  if tvOptions.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvOptions.Controller.SelectedRecords[0].RecordIndex;
  sProjectID := VarToStr(tvOptions.DataController.GetValue(iRecordID,tvOptionsProjectID.Index));
  sProjectOptionsID := VarToStr(tvOptions.DataController.GetValue(iRecordID,tvOptionsProjectOptionsID.Index));

  frmProjectOptionChoicesDEF := TfrmProjectOptionChoicesDEF.Create(self);
  try
    frmProjectOptionChoicesDEF.ProjectID := StrToIntDef(sProjectID,0);
    frmProjectOptionChoicesDEF.ProjectOptionsID := StrToIntDef(sProjectOptionsID,0);
    frmProjectOptionChoicesDEF.ShowModal;
  finally
    frmProjectOptionChoicesDEF.Release;
    GetOptionsData;
  end;
end;

procedure TfrmCabinetOptionsProgramDEF.tvOptionsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmCabinetOptionsProgramDEF.tvOptionsGeneralCategoryGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  {$region 'General Cate. Sort'}
  if ContainsText(AText,'1 - ') then AText := StringReplace(AText,'1 - ','',[])
  else
  if ContainsText(AText,'2 - ') then AText := StringReplace(AText,'2 - ','',[])
  else
  if ContainsText(AText,'3 - ') then AText := StringReplace(AText,'3 - ','',[])
  else
  if ContainsText(AText,'4 - ') then AText := StringReplace(AText,'4 - ','',[])
  else
  if ContainsText(AText,'5 - ') then AText := StringReplace(AText,'5 - ','',[])
  else
  if ContainsText(AText,'6 - ') then AText := StringReplace(AText,'5 - ','',[])
  else
  if ContainsText(AText,'7 - ') then AText := StringReplace(AText,'5 - ','',[]);
  {$endregion}
end;

procedure TfrmCabinetOptionsProgramDEF.tvOptionsOptionsMainCategoryGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  {$region 'Main Cate. Sort'}
  if ContainsText(AText,'01 - ') then AText := StringReplace(AText,'01 - ','',[])
  else
  if ContainsText(AText,'02 - ') then AText := StringReplace(AText,'02 - ','',[])
  else
  if ContainsText(AText,'03 - ') then AText := StringReplace(AText,'03 - ','',[])
  else
  if ContainsText(AText,'04 - ') then AText := StringReplace(AText,'04 - ','',[])
  else
  if ContainsText(AText,'05 - ') then AText := StringReplace(AText,'05 - ','',[])
  else
  if ContainsText(AText,'06 - ') then AText := StringReplace(AText,'06 - ','',[])
  else
  if ContainsText(AText,'07 - ') then AText := StringReplace(AText,'07 - ','',[])
  else
  if ContainsText(AText,'08 - ') then AText := StringReplace(AText,'08 - ','',[])
  else
  if ContainsText(AText,'09 - ') then AText := StringReplace(AText,'09 - ','',[])
  else
  if ContainsText(AText,'10 - ') then AText := StringReplace(AText,'10 - ','',[])
  else
  if ContainsText(AText,'11 - ') then AText := StringReplace(AText,'11 - ','',[])
  else
  if ContainsText(AText,'12 - ') then AText := StringReplace(AText,'12 - ','',[])
  else
  if ContainsText(AText,'13 - ') then AText := StringReplace(AText,'13 - ','',[])
  else
  if ContainsText(AText,'14 - ') then AText := StringReplace(AText,'14 - ','',[])
  else
  if ContainsText(AText,'15 - ') then AText := StringReplace(AText,'15 - ','',[])
  else
  if ContainsText(AText,'16 - ') then AText := StringReplace(AText,'16 - ','',[])
  else
  if ContainsText(AText,'17 - ') then AText := StringReplace(AText,'17 - ','',[])
  else
  if ContainsText(AText,'18 - ') then AText := StringReplace(AText,'18 - ','',[])
  else
  if ContainsText(AText,'19 - ') then AText := StringReplace(AText,'19 - ','',[])
  else
  if ContainsText(AText,'20 - ') then AText := StringReplace(AText,'20 - ','',[]);
  {$endregion}
end;

end.
