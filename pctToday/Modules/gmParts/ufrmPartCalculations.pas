unit ufrmPartCalculations;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, ToolWin, ActnList, DBClient, Provider,
  ADODB, cxCurrencyEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmPartCalculations = class(TPCTSecureForm)
    qryPartCalculations: TADODataSet;
    dsPartCalculations: TDataSource;
    pnlMain: TPanel;
    grdPartCalculations: TcxGrid;
    tvPartCalculations: TcxGridDBTableView;
    lvPartCalculations: TcxGridLevel;
    tvPartCalculationsTotalPartID: TcxGridDBColumn;
    tvPartCalculationsTotalPart: TcxGridDBColumn;
    tvPartCalculationsPartID: TcxGridDBColumn;
    tvPartCalculationsSubPart: TcxGridDBColumn;
    tvPartCalculationsComments: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tvPartCalculationsPartIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPartCalculationsTotalPartIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);

  private
    FPartID: Integer;
    { Private declarations }
    procedure OpenDataSets;
    procedure SetPartID(const Value: Integer);
  public
    { Public declarations }
    property PartID: Integer read FPartID write SetPartID;    
  end;

var
  frmPartCalculations: TfrmPartCalculations;

implementation

uses uGasBinder, udmParts;

{$R *.dfm}

procedure TfrmPartCalculations.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  qryPartCalculations.Close;
end;

procedure TfrmPartCalculations.FormCreate(Sender: TObject);
begin
  FormRev := '0.1a';
  inherited;
end;

procedure TfrmPartCalculations.FormShow(Sender: TObject);
begin
  inherited;
  OpenDataSets;
end;

procedure TfrmPartCalculations.OpenDataSets;
begin
  qryPartCalculations.Close;
  qryPartCalculations.Parameters.ParamByName('PartID').Value := FPartID;
  qryPartCalculations.Open;
end;

procedure TfrmPartCalculations.SetPartID(const Value: Integer);
begin
  FPartID := Value;
end;

procedure TfrmPartCalculations.tvPartCalculationsPartIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighlightMe: TcxCustomGridTableItem;
begin
  inherited;
  HighlightMe := (Sender as TcxGridDBTableView).GetColumnByFieldName('PartID');

  if (HighlightMe <> nil) and
     (UpperCase(VarToStr(ARecord.Values[HighlightMe.Index])) = IntToStr(FPartID)) then
    aStyle := dmParts.styHighlight;
end;

procedure TfrmPartCalculations.tvPartCalculationsTotalPartIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighlightMe: TcxCustomGridTableItem;
begin
  inherited;
  HighlightMe := (Sender as TcxGridDBTableView).GetColumnByFieldName('TotalPartID');

  if (HighlightMe <> nil) and
     (UpperCase(VarToStr(ARecord.Values[HighlightMe.Index])) = IntToStr(FPartID)) then
    aStyle := dmParts.styHighlight;
end;

end.
