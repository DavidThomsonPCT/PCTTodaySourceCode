unit ufrmPMOptionsProgram;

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
  frCoreClasses, cxGridExportLink, Vcl.Menus, cxButtons, cxHyperLinkEdit,
  FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys,
  FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, System.UITypes,
  System.StrUtils;

type
  TfrmPMOptionsProgram = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    pnlProjectInfo: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    dsProjectInfo: TDataSource;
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
    cxLabel3: TcxLabel;
    edtProgramName: TcxDBTextEdit;
    SaveDialog1: TSaveDialog;
    ToolButton2: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    tvOptionsID: TcxGridDBColumn;
    tvOptionsSortOrder: TcxGridDBColumn;
    tvOptionsOptionCode: TcxGridDBColumn;
    tvOptionsProjectRoomID: TcxGridDBColumn;
    tvOptionsDescription: TcxGridDBColumn;
    tvOptionsProcessingNotes: TcxGridDBColumn;
    tvOptionsSpecSheet: TcxGridDBColumn;
    tvOptionsGeneralCategory: TcxGridDBColumn;
    tvOptionsMainCategory: TcxGridDBColumn;
    tvOptionsLocation: TcxGridDBColumn;
    datProjectOptions: TFDQuery;
    dsProjectOptions: TDataSource;
    tvOptionsGeneralSort: TcxGridDBColumn;
    tvOptionsMainSort: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvOptionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOptionsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure ToolButton3Click(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure tvOptionsGeneralCategoryGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvOptionsMainCategoryGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    FProjectID: integer;
    FUserID: String;
    procedure GetOptionsData;
    procedure SaveOptions;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmPMOptionsProgram: TfrmPMOptionsProgram;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, uGridOperations;

procedure TfrmPMOptionsProgram.acCancelExecute(Sender: TObject);
begin
  datProjectOptions.Cancel;
  datProjectOptions.CancelUpdates;
end;

procedure TfrmPMOptionsProgram.acSaveExecute(Sender: TObject);
begin
  SaveOptions;
end;

procedure TfrmPMOptionsProgram.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datProjectOptions.Active and ((datProjectOptions.State in [dsEdit, dsInsert]) or (datProjectOptions.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPMOptionsProgram.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datProjectOptions.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveOptions
    else
    begin
      datProjectOptions.Cancel;
      datProjectOptions.CancelUpdates;
    end;
  end;
end;

procedure TfrmPMOptionsProgram.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmPMOptionsProgram.FormShow(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open;

  SaveGridToRegistry(tvOptions);

  GetOptionsData;
  ToolBar1.SetFocus;
end;

procedure TfrmPMOptionsProgram.GetOptionsData;
begin
  datProjectOptions.Close;
  datProjectOptions.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectOptions.Open;

  tvOptions.DataController.Groups.FullExpand
end;

procedure TfrmPMOptionsProgram.SaveOptions;
var
  iErrors: integer;
begin
  if datProjectOptions.State in [dsEdit, dsInsert] then datProjectOptions.Post;
  if datProjectOptions.ChangeCount > 0 then
  begin
    dmProjectPlansAmendments.conMPCS.StartTransaction;
    iErrors := datProjectOptions.ApplyUpdates;
    if iErrors = 0 then
    begin
      datProjectOptions.CommitUpdates;
      dmProjectPlansAmendments.conMPCS.Commit;
    end
    else
    dmProjectPlansAmendments.conMPCS.Rollback;
  end;
end;

procedure TfrmPMOptionsProgram.ToolButton3Click(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdOptions, False, True, True, 'xls');
  end;
end;

procedure TfrmPMOptionsProgram.tvOptionsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmPMOptionsProgram.tvOptionsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvOptionsProcessingNotes) or
      (AItem = tvOptionsSpecSheet) then
  AAllow := True;
end;

procedure TfrmPMOptionsProgram.tvOptionsGeneralCategoryGetDisplayText(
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

procedure TfrmPMOptionsProgram.tvOptionsMainCategoryGetDisplayText(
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
