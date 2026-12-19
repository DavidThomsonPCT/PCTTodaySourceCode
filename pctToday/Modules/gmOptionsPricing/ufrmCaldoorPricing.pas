unit ufrmCaldoorPricing;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.UI.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  FireDAC.VCLUI.Wait, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxImageComboBox,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxGridCustomView, cxGridLevel, cxGrid,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, System.StrUtils, PCTExpandAll,
  PCTCollapseAll, System.Actions, Vcl.ActnList, cxDBEditRepository,
  cxEditRepositoryItems, cxContainer, cxMemo, Vcl.Menus;

type
  TfrmCalDoorPricing = class(TForm)
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    dsPricing: TDataSource;
    lvPricing: TcxGridLevel;
    grdPricing: TcxGrid;
    btvPricing: TcxGridDBBandedTableView;
    qryWoodTypes: TFDQuery;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    ToolButton2: TToolButton;
    btnExportExcel: TToolButton;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    cxEditRepository1: TcxEditRepository;
    cbPanel: TcxEditRepositoryLookupComboBoxItem;
    qryPanels: TFDQuery;
    dsPanels: TDataSource;
    cbConstruction: TcxEditRepositoryLookupComboBoxItem;
    qryConstructions: TFDQuery;
    dsConstructions: TDataSource;
    cbAppliedMoldings: TcxEditRepositoryImageComboBoxItem;
    edtEffectiveDate: TcxEditRepositoryDateItem;
    qryStyles: TFDQuery;
    dsStyles: TDataSource;
    qryRails: TFDQuery;
    dsRails: TDataSource;
    cbStyles: TcxEditRepositoryLookupComboBoxItem;
    cbRails: TcxEditRepositoryLookupComboBoxItem;
    cmdSave: TFDCommand;
    savePricingSheet: TFDQuery;
    savePrice: TFDCommand;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Construction1: TMenuItem;
    Panels1: TMenuItem;
    RailSizes1: TMenuItem;
    StyleSizes1: TMenuItem;
    WoodTypes1: TMenuItem;
    datPricing: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure Construction1Click(Sender: TObject);
    procedure Panels1Click(Sender: TObject);
    procedure RailSizes1Click(Sender: TObject);
    procedure StyleSizes1Click(Sender: TObject);
    procedure WoodTypes1Click(Sender: TObject);
  private
    procedure OpenPricing;
    procedure CreateGridColumns;
    function GetWoodType(const aWoodTypeID: String): String;
    procedure SavePricing;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCalDoorPricing: TfrmCalDoorPricing;

implementation

{$R *.dfm}

uses udmOptionsPricing, ufrmCalDoorConstructionsDEF, ufrmCalDoorPanelsDEF,
  ufrmCalDoorRailSizesDEF, ufrmCalDoorStyleSizesDEF, ufrmCalDoorWoodTypesDEF;

procedure TfrmCalDoorPricing.acCancelExecute(Sender: TObject);
begin
  ToolBar1.SetFocus;
  datPricing.Cancel;
  OpenPricing;
end;

procedure TfrmCalDoorPricing.acSaveExecute(Sender: TObject);
begin
  if datPricing.State in [dsEdit, dsInsert] then datPricing.Post;
  SavePricing;
  OpenPricing;
end;

procedure TfrmCalDoorPricing.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datPricing.Active and ((datPricing.State in [dsInsert, dsEdit]) or (datPricing.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCalDoorPricing.Construction1Click(Sender: TObject);
var
  frmCalDoorConstructionsDEF: TfrmCalDoorConstructionsDEF;
begin
  frmCalDoorConstructionsDEF := TfrmCalDoorConstructionsDEF.Create(Self);
  try
    frmCalDoorConstructionsDEF.ShowModal;
  finally
    frmCalDoorConstructionsDEF.Release;
    qryConstructions.Close;
    qryConstructions.Open();
  end;
end;

procedure TfrmCalDoorPricing.CreateGridColumns;
var
  i: Integer;
begin
  {$region 'Caldoor'}
  btvPricing.ClearItems;
  btvPricing.DataController.CreateAllItems;
  btvPricing.Bands[0].Width := 545;
  btvPricing.Bands[1].Width := 600;
  btvPricing.Bands[2].Width := 250;
  for i := 0 to btvPricing.ColumnCount - 1 do
  begin
    if ContainsText(btvPricing.Columns[i].Caption, 'PricingSheetID') then
    begin
      btvPricing.Columns[i].Caption := 'Pricing Sheet';
      btvPricing.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(btvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(btvPricing.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(btvPricing.Columns[i].Properties).DisplayFormat := '0';
      btvPricing.Columns[i].Width := 55;
      btvPricing.Columns[i].Visible := False;
      btvPricing.Columns[i].Position.BandIndex := 0;
    end
    else
    if ContainsText(btvPricing.Columns[i].Caption, 'EffectiveDate') then
    begin
      btvPricing.Columns[i].Caption := 'Effective Date';
      btvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      btvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      btvPricing.Columns[i].RepositoryItem := edtEffectiveDate;
      btvPricing.Columns[i].Width := 70;
      btvPricing.Columns[i].Visible := True;
      btvPricing.Columns[i].Position.BandIndex := 0;
    end
    else
    if ContainsText(btvPricing.Columns[i].Caption, 'CalDoorPanelID') then
    begin
      btvPricing.Columns[i].Caption := 'Panel';
      btvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      btvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      btvPricing.Columns[i].RepositoryItem := cbPanel;
      TcxTextEditProperties(btvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      btvPricing.Columns[i].Width := 100;
      btvPricing.Columns[i].Visible := True;
      btvPricing.Columns[i].Position.BandIndex := 0;
    end
    else
    if ContainsText(btvPricing.Columns[i].Caption, 'CalDoorStyleSizesID') then
    begin
      btvPricing.Columns[i].Caption := 'Style Size';
      btvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      btvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      btvPricing.Columns[i].RepositoryItem := cbStyles;
      TcxTextEditProperties(btvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      btvPricing.Columns[i].Width := 100;
      btvPricing.Columns[i].Visible := True;
      btvPricing.Columns[i].Position.BandIndex := 0;
    end
    else
    if ContainsText(btvPricing.Columns[i].Caption, 'CalDoorRailSizesID') then
    begin
      btvPricing.Columns[i].Caption := 'Rail Size';
      btvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      btvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      btvPricing.Columns[i].RepositoryItem := cbRails;
      TcxTextEditProperties(btvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      btvPricing.Columns[i].Width := 100;
      btvPricing.Columns[i].Visible := True;
      btvPricing.Columns[i].Position.BandIndex := 0;
    end
    else
    if ContainsText(btvPricing.Columns[i].Caption, 'CalDoorConstructionID') then
    begin
      btvPricing.Columns[i].Caption := 'Construction';
      btvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      btvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      btvPricing.Columns[i].RepositoryItem := cbConstruction;
      TcxTextEditProperties(btvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      btvPricing.Columns[i].Width := 110;
      btvPricing.Columns[i].Visible := True;
      btvPricing.Columns[i].Position.BandIndex := 0;
    end
    else
    if ContainsText(btvPricing.Columns[i].Caption, 'CalDoorAppliedMoldings') then
    begin
      btvPricing.Columns[i].Caption := 'Applied Moldings';
      btvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      btvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      btvPricing.Columns[i].RepositoryItem := cbAppliedMoldings;
      TcxTextEditProperties(btvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      btvPricing.Columns[i].Width := 65;
      btvPricing.Columns[i].Visible := True;
      btvPricing.Columns[i].Position.BandIndex := 0;
    end
    else
    if ContainsText(btvPricing.Columns[i].Caption, 'Notes') then
    begin
      btvPricing.Columns[i].Caption := 'Notes';
      btvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      btvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(btvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      btvPricing.Columns[i].Width := 60;
      btvPricing.Columns[i].Visible := True;
      btvPricing.Columns[i].Position.BandIndex := 2;
    end
    else
    begin   //DBBandedColumn
      btvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      btvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxCurrencyEditProperties(btvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(btvPricing.Columns[i].Properties).ReadOnly := False;
      btvPricing.Columns[i].Width := 75;
      btvPricing.Columns[i].Tag := StrToIntDef(btvPricing.Columns[i].Caption,-1);
      btvPricing.Columns[i].Caption := GetWoodType(btvPricing.Columns[i].Caption);
      btvPricing.Columns[i].Position.BandIndex := 1;
    end;
  end;
  btvPricing.DataController.Groups.FullExpand;
  btvPricing.Controller.FocusedRowIndex := 0;
  {$endregion}
end;

procedure TfrmCalDoorPricing.FormShow(Sender: TObject);
begin
  qryPanels.Close;
  qryPanels.Open();

  qryStyles.Close;
  qryStyles.Open();

  qryRails.Close;
  qryRails.Open();

  qryConstructions.Close;
  qryConstructions.Open();

  qryWoodTypes.Close;
  qryWoodTypes.Open();

  OpenPricing;
  CreateGridColumns;
end;

function TfrmCalDoorPricing.GetWoodType(const aWoodTypeID: String): String;
var
  iWoodPlanID: integer;
begin
  iWoodPlanID := StrTointDef(aWoodTypeID,0);
  Result := 'No Wood Type Found';
  if qryWoodTypes.Locate('ID',iWoodPlanID,[]) then
    Result := qryWoodTypes.FieldByName('Description').AsString;
end;

procedure TfrmCalDoorPricing.OpenPricing;
var
  i, iID: integer;
begin
  datPricing.Close;
  datPricing.Open();

  for I := 0 to datPricing.FieldCount - 1 do
  begin
    if TryStrToInt(datPricing.Fields[i].FieldName,iID) then datPricing.Fields[i].ReadOnly := False;
  end;
end;

procedure TfrmCalDoorPricing.Panels1Click(Sender: TObject);
var
  frmCalDoorPanelsDEF: TfrmCalDoorPanelsDEF;
begin
  frmCalDoorPanelsDEF := TfrmCalDoorPanelsDEF.Create(Self);
  try
    frmCalDoorPanelsDEF.ShowModal;
  finally
    frmCalDoorPanelsDEF.Release;
    qryPanels.Close;
    qryPanels.Open();
  end;
end;

procedure TfrmCalDoorPricing.RailSizes1Click(Sender: TObject);
var
  frmCalDoorRailSizesDEF: TfrmCalDoorRailSizesDEF;
begin
  frmCalDoorRailSizesDEF := TfrmCalDoorRailSizesDEF.Create(Self);
  try
    frmCalDoorRailSizesDEF.ShowModal;
  finally
    frmCalDoorRailSizesDEF.Release;
    qryRails.Close;
    qryRails.Open();
  end;
end;

procedure TfrmCalDoorPricing.SavePricing;
var
  I: Integer;
begin
  datPricing.DisableControls;
  datPricing.First;

  while not datPricing.eof do
  begin
    savePricingSheet.Close;
    savePricingSheet.ParamByName('PricingSheetID').AsInteger := datPricing.FieldByName('PricingSheetID').AsInteger;
    savePricingSheet.ParamByName('EffectiveDate').AsDateTime := datPricing.FieldByName('EffectiveDate').AsDateTime;
    savePricingSheet.ParamByName('CalDoorPanelID').AsInteger := datPricing.FieldByName('CalDoorPanelID').AsInteger;
    savePricingSheet.ParamByName('CalDoorConstructionID').AsInteger := datPricing.FieldByName('CalDoorConstructionID').AsInteger;
    savePricingSheet.ParamByName('CalDoorStyleSizesID').AsInteger := datPricing.FieldByName('CalDoorStyleSizesID').AsInteger;
    savePricingSheet.ParamByName('CalDoorRailSizesID').AsInteger := datPricing.FieldByName('CalDoorRailSizesID').AsInteger;
    savePricingSheet.ParamByName('CalDoorAppliedMoldings').AsBoolean := datPricing.FieldByName('CalDoorAppliedMoldings').AsBoolean;
    savePricingSheet.ParamByName('Notes').AsString := datPricing.FieldByName('Notes').AsString;
    savePricingSheet.Open();

    for I := 7 to datPricing.FieldCount - 2 do
    begin
      savePrice.ParamByName('PricingSheetID').AsInteger := savePricingSheet.FieldByName('PricingSheetID').AsInteger;
      savePrice.ParamByName('WoodTypeID').AsInteger := StrTointDef(datPricing.Fields[I].FieldName,0);
      savePrice.ParamByName('Price').AsCurrency := datPricing.Fields[I].AsCurrency;
      savePrice.Execute();
    end;
    datPricing.Next;
  end;
  datPricing.EnableControls;
  savePricingSheet.Close;
end;

procedure TfrmCalDoorPricing.StyleSizes1Click(Sender: TObject);
var
  frmCalDoorStyleSizesDEF: TfrmCalDoorStyleSizesDEF;
begin
  frmCalDoorStyleSizesDEF := TfrmCalDoorStyleSizesDEF.Create(Self);
  try
    frmCalDoorStyleSizesDEF.ShowModal;
  finally
    frmCalDoorStyleSizesDEF.Release;
    qryStyles.Close;
    qryStyles.Open();
  end;
end;

procedure TfrmCalDoorPricing.WoodTypes1Click(Sender: TObject);
var
  frmCalDoorWoodTypesDEF: TfrmCalDoorWoodTypesDEF;
begin
  frmCalDoorWoodTypesDEF := TfrmCalDoorWoodTypesDEF.Create(Self);
  try
    frmCalDoorWoodTypesDEF.ShowModal;
  finally
    frmCalDoorWoodTypesDEF.Release;
    qryWoodTypes.Close;
    qryWoodTypes.Open();
  end;
end;

end.
