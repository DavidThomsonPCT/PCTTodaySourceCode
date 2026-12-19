unit ufrmOptionsPriceDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList, PCTPrint,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Data.DB,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, System.StrUtils,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Datasnap.DBClient, Datasnap.Provider,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxCurrencyEdit, System.Character, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids,
  System.UITypes, cxMaskEdit, cxDropDownEdit, cxCalendar, cxMemo, PCTExpandAll,
  PCTCollapseAll, dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxGridExportLink, cxDBLookupComboBox;

type
  TfrmOptionsPriceDEF = class(TForm)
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
    pnlProjectInfo: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtBuilderName: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    dsProjectInfo: TDataSource;
    cxLabel3: TcxLabel;
    edtVersion: TcxDBTextEdit;
    dsPricing: TDataSource;
    dsOptionInfo: TDataSource;
    qryOptionInfo: TFDQuery;
    qryProjectInfo: TFDQuery;
    datPricing: TFDQuery;
    qryPlans: TFDQuery;
    updPricing: TFDCommand;
    insPricing: TFDCommand;
    JvCaptionPanel1: TJvCaptionPanel;
    grdPricing: TcxGrid;
    tvPricing: TcxGridDBTableView;
    lvPricing: TcxGridLevel;
    datOptionsPricingProgram: TFDQuery;
    dsOptionsPricingProgram: TDataSource;
    cxLabel4: TcxLabel;
    mComments: TcxDBMemo;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    edtLoggedDate: TcxDBDateEdit;
    edtLoggedBy: TcxDBTextEdit;
    lvRetail: TcxGridLevel;
    tvRetail: TcxGridDBTableView;
    qryRetail: TFDQuery;
    dsRetail: TDataSource;
    btnCopy: TButton;
    cmdCopyPricing: TFDCommand;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    qryPreviousPricing: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    insProjectPlans: TFDCommand;
    datStructural: TFDQuery;
    dsStructural: TDataSource;
    updStructural: TFDCommand;
    lvStructural: TcxGridLevel;
    tvStructural: TcxGridDBTableView;
    cxLabel7: TcxLabel;
    edtMarkUp: TcxDBCurrencyEdit;
    procedure FormShow(Sender: TObject);
    procedure tvPricingCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPricingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure tvRetailEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnCopyClick(Sender: TObject);
    procedure btnExportExcelClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdPricingActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
  private
    FProjectID: integer;
    FProjectOptionsPricingProgramID: integer;
    FUserID: String;
    procedure OpenPricing;
    function GetPlan(const aPlanID: String): String;
    procedure SavePricing;
    procedure CreateGridColumns;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property ProjectOptionsPricingProgramID: integer read FProjectOptionsPricingProgramID write FProjectOptionsPricingProgramID;
    property UserID: String read FUserID write FUserID;
    procedure ValidatePrice(Sender: TObject);
    procedure FormatToCurrency(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
        var AText: string);
    procedure CellStyle(Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
        AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  end;

var
  frmOptionsPriceDEF: TfrmOptionsPriceDEF;

implementation

{$R *.dfm}

uses udmOptions;

procedure TfrmOptionsPriceDEF.acCancelExecute(Sender: TObject);
begin
  datOptionsPricingProgram.Cancel;
  datOptionsPricingProgram.Cancel;
  OpenPricing;
end;

procedure TfrmOptionsPriceDEF.acSaveExecute(Sender: TObject);
begin
  if datPricing.State in [dsEdit, dsInsert] then datPricing.Post;
  if datOptionsPricingProgram.State in [dsEdit, dsInsert] then datOptionsPricingProgram.Post;
  if datStructural.State in [dsEdit, dsInsert] then datStructural.Post;
  SavePricing;
  OpenPricing;
end;

procedure TfrmOptionsPriceDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datPricing.Active and ((datPricing.State in [dsEdit, dsInsert]) or (datPricing.ChangeCount > 0))) or
     (datOptionsPricingProgram.Active and (datOptionsPricingProgram.State in [dsEdit, dsInsert])) or
      (datStructural.Active and ((datStructural.State in [dsEdit, dsInsert]) or (datStructural.ChangeCount > 0)));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmOptionsPriceDEF.btnCopyClick(Sender: TObject);
var
  sMessage: String;
begin
  sMessage :=
    'You are about to copy ALL the options pricing from pricing version %. '+
        #13+#10+#13+#10+'Would you like to proceed?';

  qryPreviousPricing.Close;
  qryPreviousPricing.ParamByName('ProjectID').AsInteger := FProjectID;
  qryPreviousPricing.ParamByName('PlanID').AsInteger := qryPlans.FieldByName('ID').AsInteger;
  qryPreviousPricing.ParamByName('ProjectOptionsPricingProgramID').AsInteger := FProjectOptionsPricingProgramID;
  qryPreviousPricing.Open();

  if qryPreviousPricing.RecordCount = 1 then
  begin
    sMessage := StringReplace(sMessage,'%',qryPreviousPricing.FieldByName('Version').AsString,[]);

    if (MessageDlg(sMessage, mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      cmdCopyPricing.ParamByName('ProjectOptionsPricingProgramID').AsInteger := FProjectOptionsPricingProgramID;
      cmdCopyPricing.Execute();

      datOptionsPricingProgram.Close;
      datOptionsPricingProgram.ParamByName('ProjectOptionsPricingProgramID').AsInteger := FProjectOptionsPricingProgramID;
      datOptionsPricingProgram.Open();

      OpenPricing;
      CreateGridColumns;
    end;
  end
  else
    MessageDlg('No Previous Version of Pricing Available.', mtError, [mbOK], 0);

  ToolBar1.SetFocus;
end;

procedure TfrmOptionsPriceDEF.btnExportExcelClick(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdPricing, False, True, True, 'xls');
  end;
end;

procedure TfrmOptionsPriceDEF.CellStyle(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
  var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue,'N/A') then aStyle := dmOptions.styGrey;
end;

procedure TfrmOptionsPriceDEF.CreateGridColumns;
var
  i: Integer;
begin
  {$region 'Builder Pricing'}
  tvPricing.ClearItems;
  tvPricing.DataController.CreateAllItems;
  for i := 0 to tvPricing.ColumnCount - 1 do
  begin
    if ContainsText(tvPricing.Columns[i].Caption, 'RowNumber') then
    begin
      tvPricing.Columns[i].Caption := 'Row #';
      tvPricing.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvPricing.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvPricing.Columns[i].Properties).DisplayFormat := '0';
      tvPricing.Columns[i].Width := 55;
      tvPricing.Columns[i].Visible := False;
    end
    else
    if ContainsText(tvPricing.Columns[i].Caption, 'ID') then
    begin
      tvPricing.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvPricing.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvPricing.Columns[i].Properties).DisplayFormat := '0';
      tvPricing.Columns[i].Width := 55;
      tvPricing.Columns[i].Visible := False;
    end
    else
    if ContainsText(tvPricing.Columns[i].Caption, 'OptionCode') then
    begin
      tvPricing.Columns[i].Caption := 'Option Code';
      tvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      tvPricing.Columns[i].Width := 95;
      tvPricing.Columns[i].SortOrder := TcxDataSortOrder.soAscending;
      tvPricing.Columns[i].FooterAlignmentHorz := taCenter;
      tvPricing.DataController.Summary.FooterSummaryItems.Add(tvPricing.Columns[i],spFooter, skCount);
    end
    else
    if ContainsText(tvPricing.Columns[i].Caption, 'GeneralCategory') then
    begin
      tvPricing.Columns[i].Caption := 'General Category';
      tvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      tvPricing.Columns[i].Width := 150;
      tvPricing.Columns[i].Visible := False;
    end
    else

    if ContainsText(tvPricing.Columns[i].Caption, 'MainCategory') then
    begin
      tvPricing.Columns[i].Caption := 'Main Category';
      tvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      tvPricing.Columns[i].Width := 150;
      tvPricing.Columns[i].SortOrder := TcxDataSortOrder.soAscending;
      tvPricing.Columns[i].SortIndex := 1;
      tvPricing.Columns[i].GroupIndex := 0;
    end
    else

    if ContainsText(tvPricing.Columns[i].Caption, 'SubCategory') then
    begin
      tvPricing.Columns[i].Caption := 'Sub Category';
      tvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      tvPricing.Columns[i].Width := 150;
      tvPricing.Columns[i].Visible := False;
    end
    else

    if ContainsText(tvPricing.Columns[i].Caption, 'Option') then
    begin
      tvPricing.Columns[i].Caption := 'Description';
      tvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      tvPricing.Columns[i].Width := 250;
    end
    else
    begin
      tvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxCurrencyEditProperties(tvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvPricing.Columns[i].Properties).ReadOnly := False;
      tvPricing.Columns[i].Width := 65;
      tvPricing.Columns[i].Tag := StrToIntDef(tvPricing.Columns[i].Caption,-1);
      tvPricing.Columns[i].Caption := 'Plan '+GetPlan(tvPricing.Columns[i].Caption)+' Bld.Price';
      tvPricing.Columns[i].Properties.OnEditValueChanged := ValidatePrice;
      tvPricing.Columns[i].OnGetDisplayText := FormatToCurrency;
      tvPricing.Columns[i].Styles.OnGetContentStyle := CellStyle
    end;
  end;
  tvPricing.DataController.Groups.FullExpand;
  tvPricing.Controller.FocusedRowIndex := 0;
  {$endregion}

  {$region 'Retail Pricing'}
  tvRetail.ClearItems;
  tvRetail.DataController.CreateAllItems;
  for i := 0 to tvRetail.ColumnCount - 1 do
  begin
    if ContainsText(tvRetail.Columns[i].Caption, 'RowNumber') then
    begin
      tvRetail.Columns[i].Caption := 'Row #';
      tvRetail.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).DisplayFormat := '0';
      tvRetail.Columns[i].Width := 55;
      tvRetail.Columns[i].Visible := False;
    end
    else
    if ContainsText(tvRetail.Columns[i].Caption, 'ID') then
    begin
      tvRetail.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).DisplayFormat := '0';
      tvRetail.Columns[i].Width := 55;
      tvRetail.Columns[i].Visible := False;
    end
    else
    if ContainsText(tvRetail.Columns[i].Caption, 'OptionCode') then
    begin
      tvRetail.Columns[i].Caption := 'Option Code';
      tvRetail.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvRetail.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvRetail.Columns[i].Properties).Alignment.Horz := taCenter;
      tvRetail.Columns[i].Width := 95;
      tvRetail.Columns[i].SortOrder := TcxDataSortOrder.soAscending;
      tvRetail.Columns[i].FooterAlignmentHorz := taCenter;
      tvRetail.DataController.Summary.FooterSummaryItems.Add(tvRetail.Columns[i],spFooter, skCount);
    end
    else
    if ContainsText(tvRetail.Columns[i].Caption, 'GeneralCategory') then
    begin
      tvRetail.Columns[i].Caption := 'General Category';
      tvRetail.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvRetail.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvRetail.Columns[i].Properties).Alignment.Horz := taCenter;
      tvRetail.Columns[i].Width := 150;
      tvRetail.Columns[i].Visible := False;
    end
    else

    if ContainsText(tvRetail.Columns[i].Caption, 'MainCategory') then
    begin
      tvRetail.Columns[i].Caption := 'Main Category';
      tvRetail.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvRetail.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvRetail.Columns[i].Properties).Alignment.Horz := taCenter;
      tvRetail.Columns[i].Width := 150;
      tvRetail.Columns[i].SortOrder := TcxDataSortOrder.soAscending;
      tvRetail.Columns[i].SortIndex := 1;
      tvRetail.Columns[i].GroupIndex := 0;
    end
    else

    if ContainsText(tvRetail.Columns[i].Caption, 'SubCategory') then
    begin
      tvRetail.Columns[i].Caption := 'Sub Category';
      tvRetail.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvRetail.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvRetail.Columns[i].Properties).Alignment.Horz := taCenter;
      tvRetail.Columns[i].Width := 150;
      tvRetail.Columns[i].Visible := False;
    end
    else

    if ContainsText(tvRetail.Columns[i].Caption, 'Option') then
    begin
      tvRetail.Columns[i].Caption := 'Description';
      tvRetail.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvRetail.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvRetail.Columns[i].Properties).Alignment.Horz := taCenter;
      tvRetail.Columns[i].Width := 250;
    end
    else
    begin
      tvRetail.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvRetail.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).ReadOnly := False;
      tvRetail.Columns[i].Width := 65;
      tvRetail.Columns[i].Tag := StrToIntDef(tvRetail.Columns[i].Caption,-1);
      tvRetail.Columns[i].Caption := 'Plan '+GetPlan(tvRetail.Columns[i].Caption)+' Bld.Price';
      tvRetail.Columns[i].Properties.OnEditValueChanged := ValidatePrice;
      tvRetail.Columns[i].OnGetDisplayText := FormatToCurrency;
      tvRetail.Columns[i].Styles.OnGetContentStyle := CellStyle
    end;
  end;
  tvRetail.DataController.Groups.FullExpand;
  tvRetail.Controller.FocusedRowIndex := 0;
  {$endregion}

  {$region 'Structural Pricing'}
  tvStructural.ClearItems;
  tvStructural.DataController.CreateAllItems;
  for i := 0 to tvStructural.ColumnCount - 1 do
  begin
    if ContainsText(tvStructural.Columns[i].Caption, 'RowNumber') then
    begin
      tvStructural.Columns[i].Caption := 'Row #';
      tvStructural.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvStructural.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvStructural.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvStructural.Columns[i].Properties).DisplayFormat := '0';
      tvStructural.Columns[i].Width := 55;
      tvStructural.Columns[i].Visible := False;
    end
    else
    if ContainsText(tvStructural.Columns[i].Caption, 'ID') then
    begin
      tvStructural.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvStructural.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvStructural.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvStructural.Columns[i].Properties).DisplayFormat := '0';
      tvStructural.Columns[i].Width := 55;
      tvStructural.Columns[i].Visible := False;
    end
    else
    if ContainsText(tvStructural.Columns[i].Caption, 'OptionCode') then
    begin
      tvStructural.Columns[i].Caption := 'Option Code';
      tvStructural.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvStructural.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvStructural.Columns[i].Properties).Alignment.Horz := taCenter;
      tvStructural.Columns[i].Width := 95;
      tvStructural.Columns[i].SortOrder := TcxDataSortOrder.soAscending;
      tvStructural.Columns[i].FooterAlignmentHorz := taCenter;
      tvStructural.DataController.Summary.FooterSummaryItems.Add(tvStructural.Columns[i],spFooter, skCount);
    end
    else
    if ContainsText(tvStructural.Columns[i].Caption, 'GeneralCategory') then
    begin
      tvStructural.Columns[i].Caption := 'General Category';
      tvStructural.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvStructural.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvStructural.Columns[i].Properties).Alignment.Horz := taCenter;
      tvStructural.Columns[i].Width := 150;
      tvStructural.Columns[i].Visible := False;
    end
    else

    if ContainsText(tvStructural.Columns[i].Caption, 'MainCategory') then
    begin
      tvStructural.Columns[i].Caption := 'Main Category';
      tvStructural.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvStructural.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvStructural.Columns[i].Properties).Alignment.Horz := taCenter;
      tvStructural.Columns[i].Width := 150;
      tvStructural.Columns[i].SortOrder := TcxDataSortOrder.soAscending;
      tvStructural.Columns[i].SortIndex := 1;
//      tvStructural.Columns[i].GroupIndex := 0;
    end
    else

    if ContainsText(tvStructural.Columns[i].Caption, 'SubCategory') then
    begin
      tvStructural.Columns[i].Caption := 'Sub Category';
      tvStructural.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvStructural.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvStructural.Columns[i].Properties).Alignment.Horz := taCenter;
      tvStructural.Columns[i].Width := 150;
      tvStructural.Columns[i].Visible := False;
    end
    else

    if ContainsText(tvStructural.Columns[i].Caption, 'Option') then
    begin
      tvStructural.Columns[i].Caption := 'Description';
      tvStructural.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvStructural.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvStructural.Columns[i].Properties).Alignment.Horz := taCenter;
      tvStructural.Columns[i].Width := 250;
    end
    else
    begin
      tvStructural.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvStructural.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxCurrencyEditProperties(tvStructural.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvStructural.Columns[i].Properties).ReadOnly := False;
      tvStructural.Columns[i].Width := 65;
      tvStructural.Columns[i].Tag := StrToIntDef(tvStructural.Columns[i].Caption,-1);
      tvStructural.Columns[i].Caption := 'Plan '+GetPlan(tvStructural.Columns[i].Caption)+' Bld.Price';
      tvStructural.Columns[i].Properties.OnEditValueChanged := ValidatePrice;
      tvStructural.Columns[i].OnGetDisplayText := FormatToCurrency;
      tvStructural.Columns[i].Styles.OnGetContentStyle := CellStyle
    end;
  end;
  tvStructural.DataController.Groups.FullExpand;
  tvStructural.Controller.FocusedRowIndex := 0;
  {$endregion}


  grdPricing.ActiveLevel := lvPricing;
end;

procedure TfrmOptionsPriceDEF.FormatToCurrency(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
var
  fPrice: Currency;
begin
  if not(UpperCase(AText) = 'N/A') and not(AText = '0') and (Length(AText) > 0) then
  begin
    TryStrToCurr(AText,fPrice);
    AText := FormatCurr('$,0',fPrice);
  end;
end;

procedure TfrmOptionsPriceDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datOptionsPricingProgram.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datOptionsPricingProgram.State in [dsEdit, dsInsert] then datOptionsPricingProgram.Post;
    end
    else
    begin
      datOptionsPricingProgram.Cancel;
    end;
  end;
end;

procedure TfrmOptionsPriceDEF.FormShow(Sender: TObject);
begin
  insPricing.ParamByName('ProjectID').AsInteger := FProjectID;
  insPricing.ParamByName('ProjectOptionsPricingProgramID').Asinteger := FProjectOptionsPricingProgramID;
  insPricing.Execute;

  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectOptionsPricingProgramID').AsInteger := FProjectOptionsPricingProgramID;
  qryProjectInfo.Open();

  qryPlans.Close;
  qryPlans.ParamByName('ProjectID').AsInteger := FProjectID;
  qryPlans.Open();

  qryOptionInfo.Close;
  qryOptionInfo.Open();

  datOptionsPricingProgram.Close;
  datOptionsPricingProgram.ParamByName('ProjectOptionsPricingProgramID').AsInteger := FProjectOptionsPricingProgramID;
  datOptionsPricingProgram.Open();

  OpenPricing;

  CreateGridColumns;
end;

function TfrmOptionsPriceDEF.GetPlan(const aPlanID: String): String;
var
  iPlanID: integer;
begin
  iPlanID := StrTointDef(aPlanID,0);
  Result := 'No Plan Found';
  if qryPlans.Locate('ID',iPlanID,[]) then
    Result := qryPlans.FieldByName('Plan').AsString;
end;

procedure TfrmOptionsPriceDEF.grdPricingActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  btnCopy.Enabled := ALevel = lvPricing;
end;

procedure TfrmOptionsPriceDEF.OpenPricing;
var
  i, iPlanID: integer;
begin
  datPricing.Close;
  datPricing.ParamByName('ProjectID').AsInteger := FProjectID;
  datPricing.ParamByName('ProjectOptionsPricingProgramID').AsInteger := FProjectOptionsPricingProgramID;
  datPricing.Open();

  for I := 0 to datPricing.FieldCount - 1 do
  begin
    if TryStrToInt(datPricing.Fields[i].FieldName,iPlanID) then datPricing.Fields[i].ReadOnly := False;
  end;

  qryRetail.Close;
  qryRetail.ParamByName('ProjectID').AsInteger := FProjectID;
  qryRetail.ParamByName('ProjectOptionsPricingProgramID').AsInteger := FProjectOptionsPricingProgramID;
  qryRetail.Open();

  datStructural.Close;
  datStructural.ParamByName('ProjectID').AsInteger := FProjectID;
  datStructural.ParamByName('ProjectOptionsPricingProgramID').AsInteger := FProjectOptionsPricingProgramID;
  datStructural.Open();

  for I := 0 to datStructural.FieldCount - 1 do
  begin
    if TryStrToInt(datStructural.Fields[i].FieldName,iPlanID) then datStructural.Fields[i].ReadOnly := False;
  end;

end;

procedure TfrmOptionsPriceDEF.SavePricing;
var
  I: Integer;
begin
  datPricing.DisableControls;
  datPricing.First;
  while not datPricing.eof do
  begin
    for I := 7 to datPricing.FieldCount - 1 do
    begin
      updPricing.ParamByName('Price').AsString := datPricing.Fields[i].AsString;
      updPricing.ParamByName('ProjectID').AsInteger := datPricing.FieldByName('ProjectID').AsInteger;
      updPricing.ParamByName('ProjectOptionsPricingProgramID').AsInteger := datPricing.FieldByName('ProjectOptionsPricingProgramID').AsInteger;
      updPricing.ParamByName('PlanID').AsInteger := StrToIntDef(datPricing.Fields[i].FieldName,-1);
      updPricing.ParamByName('ProjectOptionsID').AsInteger := datPricing.FieldByName('ProjectOptionsID').AsInteger;
      updPricing.Execute();
    end;
    datPricing.Next;
  end;
  insProjectPlans.ParamByName('OptionsPricingID').AsInteger := FProjectOptionsPricingProgramID;
  insProjectPlans.ParamByName('UserID').AsString := FUserID;
  insProjectPlans.Execute();

  datPricing.EnableControls;

  datStructural.DisableControls;
  datStructural.First;
  while not datStructural.eof do
  begin
    for I := 7 to datStructural.FieldCount - 1 do
    begin
      updStructural.ParamByName('Price').AsString := datStructural.Fields[i].AsString;
      updStructural.ParamByName('ProjectID').AsInteger := datStructural.FieldByName('ProjectID').AsInteger;
      updStructural.ParamByName('ProjectOptionsPricingProgramID').AsInteger := datStructural.FieldByName('ProjectOptionsPricingProgramID').AsInteger;
      updStructural.ParamByName('PlanID').AsInteger := StrToIntDef(datStructural.Fields[i].FieldName,-1);
      updStructural.ParamByName('ProjectOptionsID').AsInteger := datStructural.FieldByName('ProjectOptionsID').AsInteger;
      updStructural.Execute();
    end;
    datStructural.Next;
  end;
  insProjectPlans.ParamByName('OptionsPricingID').AsInteger := FProjectOptionsPricingProgramID;
  insProjectPlans.ParamByName('UserID').AsString := FUserID;
  insProjectPlans.Execute();

  datStructural.EnableControls;

end;

procedure TfrmOptionsPriceDEF.tvPricingCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmOptionsPriceDEF.tvPricingEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if ContainsText(AItem.Caption,'Plan') then AAllow := True;
end;

procedure TfrmOptionsPriceDEF.tvRetailEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmOptionsPriceDEF.ValidatePrice(Sender: TObject);
var
  fPrice: Currency;
begin
  if not((UpperCase(TcxTextEdit(Sender).Text) = 'N/A') or
      (TryStrToCurr(TcxTextEdit(Sender).Text,fPrice)) or
        (Length(TcxTextEdit(Sender).Text) = 0)) then
  begin
    MessageDlg('Please enter a Price or N/A.', mtError, [mbOK], 0);
    TcxTextEdit(Sender).Clear;
  end;
end;

end.
