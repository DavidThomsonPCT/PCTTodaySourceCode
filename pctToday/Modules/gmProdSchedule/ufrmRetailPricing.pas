unit ufrmRetailPricing;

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
  cxImageComboBox, cxGridExportLink;

type
  TcxImageComboBoxPropertiesAccess = class(TcxImageComboBoxProperties);

type
  TfrmRetailPricing = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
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
    dsOptionInfo: TDataSource;
    qryOptionInfo: TFDQuery;
    qryProjectInfo: TFDQuery;
    qryPlans: TFDQuery;
    JvCaptionPanel1: TJvCaptionPanel;
    grdPricing: TcxGrid;
    cxLabel4: TcxLabel;
    mComments: TcxDBMemo;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    edtLoggedDate: TcxDBDateEdit;
    edtLoggedBy: TcxDBTextEdit;
    lvRetail: TcxGridLevel;
    tvRetail: TcxGridDBTableView;
    datRetail: TFDQuery;
    dsRetail: TDataSource;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxLabel7: TcxLabel;
    cbPlans: TcxImageComboBox;
    qryProjectOptionsPricingProgram: TFDQuery;
    dsProjectOptionsPricingProgram: TDataSource;
    SaveDialog1: TSaveDialog;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    updProjectOptions: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure tvRetailEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvRetailCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure cbPlansPropertiesChange(Sender: TObject);
    procedure btnExportExcelClick(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datRetailBeforePost(DataSet: TDataSet);
  private
    FProjectID: integer;
    FProjectOptionsPricingProgramID: integer;
    FPlanID: integer;
    procedure OpenPricing;
    procedure SavePricing;
    function GetPlan(const aPlanID: String): String;
    procedure CreateGridColumns;
    procedure FormatToCurrency(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
        var AText: string);
    procedure CellStyle(Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
        AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure GeneralText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure MainText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property PlanID: integer read FPlanID write FPlanID;
    property ProjectOptionsPricingProgramID: integer read FProjectOptionsPricingProgramID write FProjectOptionsPricingProgramID;
  end;

var
  frmRetailPricing: TfrmRetailPricing;

implementation

{$R *.dfm}

uses udmOptions;

procedure TfrmRetailPricing.acCancelExecute(Sender: TObject);
begin
  datRetail.Cancel;
  datRetail.CancelUpdates;
end;

procedure TfrmRetailPricing.acSaveExecute(Sender: TObject);
begin
  if datRetail.State in [dsInsert, dsEdit] then datRetail.Post;
  SavePricing;
  OpenPricing;
  tvRetail.DataController.Groups.FullExpand;
end;

procedure TfrmRetailPricing.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datRetail.Active and (datRetail.State in [dsInsert, dsEdit]) or (datRetail.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmRetailPricing.btnExportExcelClick(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdPricing, False, True, True, 'xls');
  end;
end;

procedure TfrmRetailPricing.cbPlansPropertiesChange(Sender: TObject);
var
  sPlanID: String;
  i: integer;
begin
  if cbPlans.ItemIndex > 0 then
  begin
    sPlanID :=  VarToStr(cbPlans.Properties.Items[cbPlans.ItemIndex].Value);
    for i := 0 to tvRetail.ColumnCount - 1 do
    begin
      if (tvRetail.Columns[i].Tag <> 0) then
      begin
        tvRetail.Columns[i].Visible := (tvRetail.Columns[i].Tag = StrToInt(sPlanID));
      end;
    end;
  end
  else
  begin
    for i := 0 to tvRetail.ColumnCount - 1 do
    begin
      if (tvRetail.Columns[i].Tag <> 0) then tvRetail.Columns[i].Visible := True;
    end;
  end;
end;

procedure TfrmRetailPricing.CellStyle(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
  var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue,'N/A') then aStyle := dmOptions.styGrey;
end;

procedure TfrmRetailPricing.CreateGridColumns;
var
  i: Integer;
begin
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
//      tvRetail.Columns[i].SortOrder := TcxDataSortOrder.soAscending;
      tvRetail.Columns[i].FooterAlignmentHorz := taCenter;
      tvRetail.Columns[i].Visible := False;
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
//      tvRetail.Columns[i].SortOrder := TcxDataSortOrder.soAscending;
//      tvRetail.Columns[i].SortIndex := 1;
      tvRetail.Columns[i].GroupIndex := 0;
      tvRetail.Columns[i].Visible := False;
      tvRetail.Columns[i].OnGetDisplayText := GeneralText;
    end
    else

    if ContainsText(tvRetail.Columns[i].Caption, 'MainCategory') then
    begin
      tvRetail.Columns[i].Caption := 'Main Category';
      tvRetail.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvRetail.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvRetail.Columns[i].Properties).Alignment.Horz := taCenter;
      tvRetail.Columns[i].Width := 150;
//      tvRetail.Columns[i].SortOrder := TcxDataSortOrder.soAscending;
//      tvRetail.Columns[i].SortIndex := 2;
      tvRetail.Columns[i].GroupIndex := 1;
      tvRetail.Columns[i].Visible := False;
      tvRetail.Columns[i].OnGetDisplayText := MainText;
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

    if ContainsText(tvRetail.Columns[i].Caption, 'ProjectSortOrder') then
    begin
      tvRetail.Columns[i].Caption := 'Sort Order';
      tvRetail.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).DecimalPlaces := 1;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).DisplayFormat := '0.0';
      tvRetail.Columns[i].SortOrder := TcxDataSortOrder.soAscending;
      tvRetail.Columns[i].Width := 55;
      tvRetail.Columns[i].Visible := True;
    end
    else

    if ContainsText(tvRetail.Columns[i].Caption, 'Room') then
    begin
      tvRetail.Columns[i].Caption := 'Location';
      tvRetail.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvRetail.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvRetail.Columns[i].Properties).Alignment.Horz := taCenter;
      tvRetail.Columns[i].Width := 100;
    end
    else

    if ContainsText(tvRetail.Columns[i].Caption, 'Updated') then
    begin
      tvRetail.Columns[i].Caption := 'Updated';
      tvRetail.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).DisplayFormat := '0';
      tvRetail.Columns[i].Width := 55;
      tvRetail.Columns[i].Visible := False;
    end
    else

    begin
      tvRetail.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvRetail.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvRetail.Columns[i].Properties).ReadOnly := False;
      tvRetail.Columns[i].Width := 65;
      tvRetail.Columns[i].Tag := StrToIntDef(tvRetail.Columns[i].Caption,-1);
      tvRetail.Columns[i].Caption := 'Plan '+GetPlan(tvRetail.Columns[i].Caption)+' Retail Price';
      tvRetail.Columns[i].OnGetDisplayText := FormatToCurrency;
      tvRetail.Columns[i].Styles.OnGetContentStyle := CellStyle
    end;
  end;
  tvRetail.DataController.Groups.FullExpand;
  tvRetail.Controller.FocusedRowIndex := 0;
  {$endregion}

  for i := 0 to tvRetail.ColumnCount - 1 do
  begin
    if (tvRetail.Columns[i].Tag <> 0) and (tvRetail.Columns[i].Tag <> FPlanID) then
      tvRetail.Columns[i].Visible := False;
  end;
end;

procedure TfrmRetailPricing.datRetailBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('Updated').AsInteger := 1;
end;

procedure TfrmRetailPricing.FormatToCurrency(Sender: TcxCustomGridTableItem;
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

procedure TfrmRetailPricing.FormShow(Sender: TObject);
var
  AItem : TcxImageComboBoxItem;
begin
  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectOptionsPricingProgramID').AsInteger := FProjectOptionsPricingProgramID;
  qryProjectInfo.Open();

  qryProjectOptionsPricingProgram.Close;
  qryProjectOptionsPricingProgram.ParamByName('ProjectOptionsPricingProgramID').AsInteger := FProjectOptionsPricingProgramID;
  qryProjectOptionsPricingProgram.Open();

  qryPlans.Close;
  qryPlans.ParamByName('ProjectID').AsInteger := FProjectID;
  qryPlans.Open();
  qryPlans.First;
  cbPlans.Properties.Items.Clear;
  with cbPlans.Properties.Items.Add do
  begin
    Value := '0';
    Description := 'All';
  end;

  while not qryPlans.eof do
  begin
    with cbPlans.Properties.Items.Add do
    begin
      Value := qryPlans.FieldByName('ID').AsString;
      Description := qryPlans.FieldByName('plan').AsString;
    end;
    qryPlans.Next;
  end;
  AItem := TcxImageComboBoxPropertiesAccess(cbPlans.Properties).FindItemByValue(FPlanID);
  cbPlans.ItemIndex := AItem.Index;

  qryOptionInfo.Close;
  qryOptionInfo.Open();

  OpenPricing;

  CreateGridColumns;
end;

procedure TfrmRetailPricing.GeneralText(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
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

function TfrmRetailPricing.GetPlan(const aPlanID: String): String;
var
  iPlanID: integer;
begin
  iPlanID := StrTointDef(aPlanID,0);
  Result := 'No Plan Found';
  if qryPlans.Locate('ID',iPlanID,[]) then
    Result := qryPlans.FieldByName('Plan').AsString;
end;

procedure TfrmRetailPricing.MainText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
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

procedure TfrmRetailPricing.OpenPricing;
begin
  datRetail.Close;
  datRetail.ParamByName('ProjectID').AsInteger := FProjectID;
  datRetail.ParamByName('ProjectOptionsPricingProgramID').AsInteger := FProjectOptionsPricingProgramID;
  datRetail.Open();
  if datRetail.RecordCount > 0 then datRetail.FieldByName('Updated').ReadOnly := False;
end;

procedure TfrmRetailPricing.SavePricing;
begin
  datRetail.DisableControls;
  datRetail.Filter := 'Updated = 1';
  datRetail.Filtered := True;
  datRetail.First;
  while not datRetail.eof do
  begin
    updProjectOptions.ParamByName('ProjectOptionsID').AsInteger := datRetail.FieldByName('ProjectOptionsID').AsInteger;
    updProjectOptions.ParamByName('SortOrder').AsFloat := datRetail.FieldByName('ProjectSortOrder').AsFloat;
    updProjectOptions.ParamByName('Description').AsString := datRetail.FieldByName('Option').AsString;
    updProjectOptions.Execute();
    datRetail.Next;
  end;
  datRetail.Filtered := False;
  datRetail.EnableControls;
end;

procedure TfrmRetailPricing.tvRetailCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmRetailPricing.tvRetailEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (ContainsText(AItem.Caption,'Description')) or
      (ContainsText(AItem.Caption,'Sort')) then AAllow := True;
end;

end.
