unit ufrmWorkFlow;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxCalendar, cxHyperLinkEdit, cxContainer, cxDBEdit, Vcl.ExtCtrls,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxGridCustomView, cxClasses, cxGridLevel, cxGrid,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxLabel, dxGDIPlusClasses,
  System.ImageList, Vcl.ImgList, cxImageList, Vcl.StdCtrls, dxSparkline,
  dxBarBuiltInMenu, cxImage, cxPC, cxGridDBTableView, System.TypInfo, AdvPanel,
  JvExExtCtrls, JvImage, dxUIAClasses, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, Vcl.ComCtrls, Vcl.ToolWin,
  dxPScxEditorLnks, dxPScxCommon, dxPSContainerLnk, PCTPrint, System.UITypes,
  frxClass, frxDBSet, frCoreClasses, cxMemo;

type
  TfrmWorkFlow = class(TForm)
    pnlHeader: TPanel;
    edtWorkFlowName: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    btnSubmissions: TButton;
    cxPageControl1: TcxPageControl;
    tsTemplate: TcxTabSheet;
    pnlTemplateWorkflowStep: TPanel;
    pnlTemplateImage: TPanel;
    tvTemplate1: TcxGridDBTableView;
    lvTemplate1: TcxGridLevel;
    grdTemplate1: TcxGrid;
    tvTemplate1WorkFlowID: TcxGridDBColumn;
    tvTemplate1WorkFlowStepID: TcxGridDBColumn;
    tvTemplate1DepartmentID: TcxGridDBColumn;
    tvTemplate1SOPID: TcxGridDBColumn;
    tvTemplate1WorkFlowName: TcxGridDBColumn;
    tvTemplate1StepName: TcxGridDBColumn;
    tvTemplate1SOPName: TcxGridDBColumn;
    tvTemplate1SOPDocument: TcxGridDBColumn;
    tvTemplate1SOPDocumentPublishedDate: TcxGridDBColumn;
    tsWorkFlowSteps: TcxTabSheet;
    qryTemplate1: TFDQuery;
    dsTemplate1: TDataSource;
    qryWorkFlowStep: TFDQuery;
    dsWorkFlowStep: TDataSource;
    sbWorkFlowSteps: TScrollBox;
    imgTemplateArrow: TcxImage;
    lbTemplateDepartment: TLabel;
    qryTemplate2: TFDQuery;
    dsTemplate2: TDataSource;
    grdTemplate2: TcxGrid;
    tvTemplate2: TcxGridDBTableView;
    lvTemplate2: TcxGridLevel;
    tvTemplate2WorkFlowID: TcxGridDBColumn;
    tvTemplate2WorkFlowStepID: TcxGridDBColumn;
    tvTemplate2SOPID: TcxGridDBColumn;
    tvTemplate2TrainingGuideName: TcxGridDBColumn;
    tvTemplate2TrainingGuide: TcxGridDBColumn;
    tvTemplate2TrainingGuidePublishedDate: TcxGridDBColumn;
    pnlTemplateHeader: TPanel;
    lbTemplate1: TLabel;
    lbTemplate2: TLabel;
    lbTemplate3: TLabel;
    lbTemplate4: TLabel;
    lbTemplate6: TLabel;
    lbTemplate7: TLabel;
    shTemplate1: TShape;
    shTemplate2: TShape;
    shTemplate3: TShape;
    shTemplate4: TShape;
    shTemplate5: TShape;
    shTemplate6: TShape;
    shTemplate7: TShape;
    imgTemplateNoArrow: TcxImage;
    ToolBar1: TToolBar;
    btnPrint: TToolButton;
    frxWorkFlow: TfrxReport;
    frxDBDataset1: TfrxDBDataset;
    qryReport: TFDQuery;
    dsReport: TDataSource;
    ToolButton1: TToolButton;
    Panel1: TPanel;
    cxLabel2: TcxLabel;
    mPurpose: TcxDBMemo;
    procedure btvtWorkflowSOPDocumentGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure FormShow(Sender: TObject);
    procedure btvtWorkflowEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnSubmissionsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
  private
    FWorkFlowID: integer;
    FUserID: String;
    qry: TFDQuery;
    ds: TDataSource;
    FSecurityLevel: integer;
    procedure GetWorkFlowSteps;
    procedure CreateWorkFlowStepPanel(const aWorkFlowStepID: integer;
      const aStepName, aDepartment: String);
    procedure RemoveControls(aControl: TControl);
    { Private declarations }
  public
    { Public declarations }
    property WorkFlowID: integer read FWorkFlowID write FWorkFlowID;
    property UserID: String read FUserID write FUserID;
    property SecurityLevel: integer read FSecurityLevel write FSecurityLevel;
  end;

var
  frmWorkFlow: TfrmWorkFlow;

implementation

{$R *.dfm}

uses udmWorkFlows, ufrmWFDocsSubmission, ufrmWorkFlowPrint;

procedure TfrmWorkFlow.btnPrintClick(Sender: TObject);
var
  frmWorkFlowPrint: TfrmWorkFlowPrint;
begin
  frmWorkFlowPrint := TfrmWorkFlowPrint.Create(Self);
  try
    frmWorkFlowPrint.WorkFlowID := FWorkFlowID;
    frmWorkFlowPrint.ShowModal;
  finally
    frmWorkFlowPrint.Release;
  end;
end;

procedure TfrmWorkFlow.btnSubmissionsClick(Sender: TObject);
var
  frmWFDocsSubmission: TfrmWFDocsSubmission;
begin
  inherited;
  frmWFDocsSubmission := TfrmWFDocsSubmission.Create(self);
  try
    frmWFDocsSubmission.WorkFlowID := FWorkFlowID;
    frmWFDocsSubmission.UserID := FUserID;
    frmWFDocsSubmission.ShowModal;
  finally
    frmWFDocsSubmission.Release;
    RemoveControls(sbWorkFlowSteps);
    GetWorkFlowSteps;
    Screen.Cursor := crDefault;
    if dmWorkFlows.CloseWorkFlowForm then
    begin
      dmWorkFlows.CloseWorkFlowForm := False;
      Close;
    end;
  end;
end;

procedure TfrmWorkFlow.btvtWorkflowEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
//  if (AItem = btvtWorkflowSOPDocument) and (AItem = btvtWorkflowTrainingGuide) then AAllow := True;
end;

procedure TfrmWorkFlow.btvtWorkflowSOPDocumentGetDisplayText(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
begin
  if Length(AText) > 0 then
  begin
    AText := ExtractFilename(AText);
  end;
end;

procedure TfrmWorkFlow.CreateWorkFlowStepPanel(const aWorkFlowStepID: integer;
  const aStepName, aDepartment: String);
var
  img: TcxImage;
  pnlStep, pnlImage: TPanel;
  grd: TcxGrid;
  tv: TcxGridDBTableView;
  lv: TcxGridLevel;
  i: integer;
  AColumn: TcxGridDBColumn;
  lb :TLabel;
begin
  sbWorkFlowSteps.Visible := False;

  {$region 'DataSet'}
  qry := TFDQuery(FindComponent('qryWFS1'+IntToStr(aWorkFlowStepID)));
  if qry = nil then
  begin
    qry := TFDQuery.Create(Self);
    qry.Name := 'qryWFS1'+IntToStr(aWorkFlowStepID);
    ds := TDataSource.Create(Self);
    ds.Name := 'dsWFS1'+IntToStr(aWorkFlowStepID);
    ds.DataSet := qry;
  end;

  qry.Connection := dmWorkFlows.conWorkFlows;
  qry.SQL := qryTemplate1.SQL;
  qry.Params := qryTemplate1.Params;
  qry.Close;
  qry.Params[0].AsInteger := FWorkFlowID;
  qry.Params[1].AsInteger := aWorkFlowStepID;
  qry.Open;

  qry := TFDQuery(FindComponent('qryWFS2'+IntToStr(aWorkFlowStepID)));
  if qry = nil then
  begin
    qry := TFDQuery.Create(Self);
    qry.Name := 'qryWFS2'+IntToStr(aWorkFlowStepID);
    ds := TDataSource.Create(Self);
    ds.Name := 'dsWFS2'+IntToStr(aWorkFlowStepID);
    ds.DataSet := qry;
  end;

  qry.Connection := dmWorkFlows.conWorkFlows;
  qry.SQL := qryTemplate2.SQL;
  qry.Params := qryTemplate2.Params;
  qry.Close;
  qry.Params[0].AsInteger := FWorkFlowID;
  qry.Params[1].AsInteger := aWorkFlowStepID;
  qry.Open;
  {$endregion}

  pnlStep := TPanel.Create(Self);
  pnlStep.Parent := sbWorkFlowSteps;
  pnlStep.Name := 'pnlWorkFlowStep'+IntToStr(aWorkFlowStepID);
  pnlStep.Height := pnlTemplateWorkflowStep.Height;
  pnlStep.Width := pnlTemplateWorkflowStep.Width;
  pnlStep.Align := pnlTemplateWorkflowStep.Align;
  pnlStep.BevelEdges := pnlTemplateWorkflowStep.BevelEdges;
  pnlStep.BevelInner := pnlTemplateWorkflowStep.BevelInner;
  pnlStep.BevelKind := pnlTemplateWorkflowStep.BevelKind;
  pnlStep.BevelOuter := pnlTemplateWorkflowStep.BevelOuter;
  pnlStep.Hint := pnlStep.Name;
  pnlStep.ShowHint := True;
  pnlStep.Caption := '';

  pnlImage := TPanel.Create(Self);
  pnlImage.Parent := pnlStep;
  pnlImage.Name := 'pnlImage'+IntToStr(aWorkFlowStepID);
  pnlImage.Height := pnlTemplateImage.Height;
  pnlImage.Width := pnlTemplateImage.Width;
  pnlImage.Align := pnlTemplateImage.Align;
  pnlImage.BevelEdges := pnlTemplateImage.BevelEdges;
  pnlImage.BevelInner := pnlTemplateImage.BevelInner;
  pnlImage.BevelKind := pnlTemplateImage.BevelKind;
  pnlImage.BevelOuter := pnlTemplateImage.BevelOuter;
  pnlImage.Hint := pnlImage.Name;
  pnlImage.ShowHint := True;

  lb := TLabel.Create(Self);
  lb.Parent := pnlImage;
  lb.Name := 'lbDept'+IntToStr(aWorkFlowStepID);
  lb.Height := lbTemplateDepartment.Height;
  lb.Width := lbTemplateDepartment.Width;
  lb.Align := lbTemplateDepartment.Align;
  lb.Alignment := lbTemplateDepartment.Alignment;
  lb.Font := lbTemplateDepartment.Font;
  lb.Caption := aDepartment;
  lb.Hint := lbTemplateDepartment.Name;
  lb.ShowHint := True;
  lb.BringToFront;

  {$region 'Grids'}
  grd := TcxGrid.Create(Self);
  grd.Parent := pnlStep;
  tv := grd.CreateView(TcxGridDBTableView) as TcxGridDBTableView;
  lv := grd.Levels.Add;
  lv.GridView := tv;
  grd.Top := grdTemplate1.Top;
  grd.Left := grdTemplate1.Left;
  grd.Width := grdTemplate1.Width;
  grd.Height := grdTemplate1.Height;
  grd.Anchors := grdTemplate1.Anchors;
//  grd.Align := alClient;

  tv.DataController.DataSource := TDataSource(FindComponent('dsWFS1'+IntToStr(aWorkFlowStepID)));
  tv.DataController.CreateAllItems;
  tv.DataController.KeyFieldNames := tvTemplate1.DataController.KeyFieldNames;
  tv.OptionsView.GroupByBox := tvTemplate1.OptionsView.GroupByBox;
  tv.OptionsView.Header := tvTemplate1.OptionsView.Header;
  tv.Styles.ContentOdd := tvTemplate1.Styles.ContentOdd;
  tv.OptionsView.CellAutoHeight := False;
  tv.OptionsBehavior.CellHints := True;

  for I := 0 to tvTemplate1.ColumnCount - 1 do
  begin
    AColumn := tv.GetColumnByFieldName(tvTemplate1.Columns[i].DataBinding.FieldName);
    AColumn.PropertiesClassName := tvTemplate1.Columns[i].PropertiesClassName;
    AColumn.Properties := tvTemplate1.Columns[i].Properties;
    AColumn.Visible := tvTemplate1.Columns[i].Visible;
    AColumn.HeaderAlignmentHorz := tvTemplate1.Columns[i].HeaderAlignmentHorz;
    AColumn.Width := tvTemplate1.Columns[i].Width;
    AColumn.Caption := tvTemplate1.Columns[i].Caption;
    AColumn.Properties.ReadOnly := True;
  end;

  grd := TcxGrid.Create(Self);
  grd.Parent := pnlStep;
  tv := grd.CreateView(TcxGridDBTableView) as TcxGridDBTableView;
  lv := grd.Levels.Add;
  lv.GridView := tv;
  grd.Top := grdTemplate2.Top;
  grd.Left := grdTemplate2.Left;
  grd.Width := grdTemplate2.Width;
  grd.Height := grdTemplate2.Height;
  grd.Anchors := grdTemplate2.Anchors;
  grd.Tag := 1;
//  grd.Align := alClient;

  tv.DataController.DataSource := TDataSource(FindComponent('dsWFS2'+IntToStr(aWorkFlowStepID)));
  tv.DataController.CreateAllItems;
  tv.DataController.KeyFieldNames := tvTemplate2.DataController.KeyFieldNames;
  tv.OptionsView.GroupByBox := tvTemplate2.OptionsView.GroupByBox;
  tv.OptionsView.Header := tvTemplate2.OptionsView.Header;
  tv.Styles.ContentOdd := tvTemplate2.Styles.ContentOdd;
  tv.OptionsBehavior.CellHints := True;

  for I := 0 to tvTemplate2.ColumnCount - 1 do
  begin
    AColumn := tv.GetColumnByFieldName(tvTemplate2.Columns[i].DataBinding.FieldName);
    AColumn.PropertiesClassName := tvTemplate2.Columns[i].PropertiesClassName;
    AColumn.Properties := tvTemplate2.Columns[i].Properties;
    AColumn.Visible := tvTemplate2.Columns[i].Visible;
    AColumn.HeaderAlignmentHorz := tvTemplate2.Columns[i].HeaderAlignmentHorz;
    AColumn.Width := tvTemplate2.Columns[i].Width;
    AColumn.Caption := tvTemplate2.Columns[i].Caption;
    AColumn.Properties.ReadOnly := True;
  end;
  {$endregion}

  img := TcxImage.Create(Self);
  img.Parent := pnlImage;
  img.Name := 'imgImage'+IntToStr(aWorkFlowStepID);
  img.Align := imgTemplateArrow.Align;
  img.Picture := imgTemplateArrow.Picture;
  img.Hint := img.Name;
  img.ShowHint := True;
  img.Properties.FitMode := imgTemplateArrow.Properties.FitMode;
  img.Transparent := imgTemplateArrow.Transparent;
  img.Style.BorderStyle := imgTemplateArrow.Style.BorderStyle;

  lb := TLabel.Create(Self);
  lb.Parent := img;
  lb.Caption := aStepName;
  lb.Top := 5;
  lb.Left := 20;
  lb.Font.Color := clBlack;
  lb.Font.Size := 11;
  lb.Font.Style := [fsBold];
  lb.AutoSize := False;
  lb.Width := 140;
  lb.Height := 89;
  lb.WordWrap := True;
  lb.Alignment := taCenter;

  sbWorkFlowSteps.Visible := True;
end;

procedure TfrmWorkFlow.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmWorkFlow.FormShow(Sender: TObject);
begin
  cxPageControl1.ActivePageIndex := 1;
  cxPageControl1.HideTabs := True;

  btnSubmissions.Enabled := FSecurityLevel >= btnSubmissions.Tag;

  GetWorkFlowSteps;
end;

procedure TfrmWorkFlow.GetWorkFlowSteps;
var
  img: TcxImage;
begin
  qryWorkFlowStep.Close;
  qryWorkFlowStep.ParamByName('WorkFlowID').AsInteger := FWorkFlowID;
  qryWorkFlowStep.Open();
  qryWorkFlowStep.First;

  if qryWorkFlowStep.RecordCount > 0 then
  begin
    while not qryWorkFlowStep.eof do
    begin
      CreateWorkFlowStepPanel
        (qryWorkFlowStep.FieldByName('WorkFlowStepID').AsInteger,
          qryWorkFlowStep.FieldByName('StepName').AsString,
           qryWorkFlowStep.FieldByName('Department').AsString);
      qryWorkFlowStep.Next;
    end;

    qryWorkFlowStep.First;
    img := Tcximage(FindComponent('imgImage'+IntToStr(qryWorkFlowStep.FieldByName('WorkFlowStepID').AsInteger)));
    img.Picture := imgTemplateNoArrow.Picture;

    {$region 'Header and Labels'}
  //  hdr := TPanel.Create(Self);
  //  hdr.Parent := sbWorkFlowSteps;
  //  hdr.Height := pnlTemplateHeader.Height;
  //  hdr.Width := pnlTemplateHeader.Width;
  //  hdr.Align := pnlTemplateHeader.Align;
  //  hdr.Hint := hdr.Name;
  //  hdr.ShowHint := True;
  //
  //  lb :=TLabel.Create(Self);
  //  lb.Parent := hdr;
  //  lb.AutoSize := lbTemplate1.AutoSize;
  //  lb.Height := lbTemplate1.Height;
  //  lb.Width := lbTemplate1.Width;
  //  lb.Left := lbTemplate1.Left;
  //  lb.Top := lbTemplate1.Top;
  //  lb.Caption := lbTemplate1.Caption;
  //  lb.WordWrap := lbTemplate1.WordWrap;
  //  lb.Alignment := lbTemplate1.Alignment;
  //
  //  lb :=TLabel.Create(Self);
  //  lb.Parent := hdr;
  //  lb.AutoSize := lbTemplate2.AutoSize;
  //  lb.Height := lbTemplate2.Height;
  //  lb.Width := lbTemplate2.Width;
  //  lb.Left := lbTemplate2.Left;
  //  lb.Top := lbTemplate2.Top;
  //  lb.Caption := lbTemplate2.Caption;
  //  lb.WordWrap := lbTemplate2.WordWrap;
  //  lb.Alignment := lbTemplate1.Alignment;
  //
  //  lb :=TLabel.Create(Self);
  //  lb.Parent := hdr;
  //  lb.AutoSize := lbTemplate3.AutoSize;
  //  lb.Height := lbTemplate3.Height;
  //  lb.Width := lbTemplate3.Width;
  //  lb.Left := lbTemplate3.Left;
  //  lb.Top := lbTemplate3.Top;
  //  lb.Caption := lbTemplate3.Caption;
  //  lb.WordWrap := lbTemplate3.WordWrap;
  //  lb.Alignment := lbTemplate1.Alignment;
  //
  //  lb :=TLabel.Create(Self);
  //  lb.Parent := hdr;
  //  lb.AutoSize := lbTemplate4.AutoSize;
  //  lb.Height := lbTemplate4.Height;
  //  lb.Width := lbTemplate4.Width;
  //  lb.Left := lbTemplate4.Left;
  //  lb.Top := lbTemplate4.Top;
  //  lb.Caption := lbTemplate4.Caption;
  //  lb.WordWrap := lbTemplate4.WordWrap;
  //  lb.Alignment := lbTemplate1.Alignment;
  //
  //  lb :=TLabel.Create(Self);
  //  lb.Parent := hdr;
  //  lb.AutoSize := lbTemplate5.AutoSize;
  //  lb.Height := lbTemplate5.Height;
  //  lb.Width := lbTemplate5.Width;
  //  lb.Left := lbTemplate5.Left;
  //  lb.Top := lbTemplate5.Top;
  //  lb.Caption := lbTemplate5.Caption;
  //  lb.WordWrap := lbTemplate5.WordWrap;
  //  lb.Alignment := lbTemplate1.Alignment;
  //
  //  lb :=TLabel.Create(Self);
  //  lb.Parent := hdr;
  //  lb.AutoSize := lbTemplate6.AutoSize;
  //  lb.Height := lbTemplate6.Height;
  //  lb.Width := lbTemplate6.Width;
  //  lb.Left := lbTemplate6.Left;
  //  lb.Top := lbTemplate6.Top;
  //  lb.Caption := lbTemplate6.Caption;
  //  lb.WordWrap := lbTemplate6.WordWrap;
  //  lb.Alignment := lbTemplate1.Alignment;
  //
  //  lb :=TLabel.Create(Self);
  //  lb.Parent := hdr;
  //  lb.AutoSize := lbTemplate7.AutoSize;
  //  lb.Height := lbTemplate7.Height;
  //  lb.Width := lbTemplate7.Width;
  //  lb.Left := lbTemplate7.Left;
  //  lb.Top := lbTemplate7.Top;
  //  lb.Caption := lbTemplate7.Caption;
  //  lb.WordWrap := lbTemplate7.WordWrap;
  //  lb.Alignment := lbTemplate1.Alignment;
  //
  //  sh := TShape.Create(Self);
  //  sh.Parent := hdr;
  //  sh.Top := 0;
  //  sh.Height := hdr.Height;
  //  sh.Width := 2;
  //  sh.Left := shTemplate1.Left;
  //
  //  sh := TShape.Create(Self);
  //  sh.Parent := hdr;
  //  sh.Top := 0;
  //  sh.Height := hdr.Height;
  //  sh.Width := 2;
  //  sh.Left := shTemplate2.Left;
  //
  //  sh := TShape.Create(Self);
  //  sh.Parent := hdr;
  //  sh.Top := 0;
  //  sh.Height := hdr.Height;
  //  sh.Width := 2;
  //  sh.Left := shTemplate3.Left;
  //
  //  sh := TShape.Create(Self);
  //  sh.Parent := hdr;
  //  sh.Top := 0;
  //  sh.Height := hdr.Height;
  //  sh.Width := 2;
  //  sh.Left := shTemplate4.Left;
  //
  //  sh := TShape.Create(Self);
  //  sh.Parent := hdr;
  //  sh.Top := 0;
  //  sh.Height := hdr.Height;
  //  sh.Width := 2;
  //  sh.Left := shTemplate5.Left;
  //
  //  sh := TShape.Create(Self);
  //  sh.Parent := hdr;
  //  sh.Top := 0;
  //  sh.Height := hdr.Height;
  //  sh.Width := 2;
  //  sh.Left := shTemplate6.Left;
    {$endregion}

    Self.Height := Self.Height + 1;
  end;
end;

procedure TfrmWorkFlow.RemoveControls(aControl: TControl);
var
  i : integer;
  Item : TControl;
begin
  if AControl is TWinControl then

  for i := (TWinControl(aControl).ControlCount - 1) downto 0 do
  begin
    Item := TWinControl(aControl).controls[i];
    Item.Free;
  end;
end;

end.
