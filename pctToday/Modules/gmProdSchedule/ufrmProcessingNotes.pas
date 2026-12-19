unit ufrmProcessingNotes;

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
  System.UITypes;

type
  TfrmProcessingNotes = class(TForm)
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
    procedure FormShow(Sender: TObject);
    procedure tvPricingCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPricingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    FProjectID: integer;
    FAmendmentID: integer;
    FUserID: String;
    procedure OpenPricing;
    function GetPlan(const aPlanID: String): String;
    procedure SavePricing;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property AmendmentID: integer read FAmendmentID write FAmendmentID;
    property UserID: String read FUserID write FUserID;
    procedure ValidatePrice(Sender: TObject);
  end;

var
  frmProcessingNotes: TfrmProcessingNotes;

implementation

{$R *.dfm}

uses udmOptions;

procedure TfrmProcessingNotes.acCancelExecute(Sender: TObject);
begin
  OpenPricing;
end;

procedure TfrmProcessingNotes.acSaveExecute(Sender: TObject);
begin
  if datPricing.State in [dsEdit, dsInsert] then datPricing.Post;
  SavePricing;
  OpenPricing;
end;

procedure TfrmProcessingNotes.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datPricing.Active and ((datPricing.State in [dsEdit, dsInsert]) or (datPricing.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProcessingNotes.FormShow(Sender: TObject);
var
  i:  Integer;
begin
  insPricing.ParamByName('ProjectID').AsInteger := FProjectID;
  insPricing.ParamByName('AmendmentID').Asinteger := FAmendmentID;
  insPricing.Execute;

  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('AmendmentID').AsInteger := FAmendmentID;
  qryProjectInfo.Open();

  qryPlans.Close;
  qryPlans.ParamByName('ProjectID').AsInteger := FProjectID;
  qryPlans.Open();

  qryOptionInfo.Close;
  qryOptionInfo.Open();

  OpenPricing;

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
      tvPricing.Columns[i].SortIndex := 1;
    end
    else
    if ContainsText(tvPricing.Columns[i].Caption, 'Category') then
    begin
      tvPricing.Columns[i].Caption := 'Option Type';
      tvPricing.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvPricing.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvPricing.Columns[i].Properties).Alignment.Horz := taCenter;
      tvPricing.Columns[i].Width := 150;
      tvPricing.Columns[i].SortOrder := TcxDataSortOrder.soAscending;
      tvPricing.Columns[i].SortIndex := 2;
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
      tvPricing.Columns[i].Caption := 'Plan '+GetPlan(tvPricing.Columns[i].Caption)+' Price';
      tvPricing.Columns[i].Properties.OnEditValueChanged := ValidatePrice;
    end;
  end;
end;

function TfrmProcessingNotes.GetPlan(const aPlanID: String): String;
begin
  Result := 'No Plan Found';
  if qryPlans.Locate('ID',aPlanID,[]) then
    Result := qryPlans.FieldByName('Plan').AsString;
end;

procedure TfrmProcessingNotes.OpenPricing;
var
  i, iPlanID: integer;
begin
  datPricing.Close;
  datPricing.ParamByName('ProjectID').AsInteger := FProjectID;
  datPricing.ParamByName('AmendmentID').AsInteger := FAmendmentID;
  datPricing.Open();

  for I := 0 to datPricing.FieldCount - 1 do
  begin
    if TryStrToInt(datPricing.Fields[i].FieldName,iPlanID) then datPricing.Fields[i].ReadOnly := False;
  end;
end;

procedure TfrmProcessingNotes.SavePricing;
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
      updPricing.ParamByName('AmendmentID').AsInteger := datPricing.FieldByName('AmendmentID').AsInteger;
      updPricing.ParamByName('PlanID').AsInteger := StrToIntDef(datPricing.Fields[i].FieldName,-1);
      updPricing.ParamByName('OptionID').AsInteger := datPricing.FieldByName('OptionID').AsInteger;
      updPricing.Execute();
    end;
    datPricing.Next;
  end;
  datPricing.EnableControls
end;

procedure TfrmProcessingNotes.tvPricingCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmProcessingNotes.tvPricingEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if ContainsText(AItem.Caption,'Plan') then AAllow := True;
end;

procedure TfrmProcessingNotes.ValidatePrice(Sender: TObject);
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
