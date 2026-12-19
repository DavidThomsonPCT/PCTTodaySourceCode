unit ufrmJobTasks;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxmdaset,
  ADODB, StdCtrls, cxTextEdit, cxDBLookupComboBox, DBClient, Provider,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmJobTasks = class(TForm)
    pnlButtons: TPanel;
    pnlMain: TPanel;
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    grdTasks: TcxGrid;
    qryGridLayout: TADODataSet;
    dsGridLayout: TDataSource;
    tvTasksManufID: TcxGridDBColumn;
    tvTasksJobID: TcxGridDBColumn;
    tvTasksTask_ID: TcxGridDBColumn;
    tvTasksTotalQty: TcxGridDBColumn;
    tvTasksPartID: TcxGridDBColumn;
    tvTasksPartsQtyID: TcxGridDBColumn;
    btnYes: TButton;
    btnNO: TButton;
    qryParts: TADODataSet;
    dsParts: TDataSource;
    qryTasks: TADODataSet;
    dsTasks: TDataSource;
    tvTasksTask_Type: TcxGridDBColumn;
    qryPaints: TADODataSet;
    dsPaints: TDataSource;
    tvTasksPaint: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvTasksDataControllerSummaryAfterSummary(ASender: TcxDataSummary);
    procedure tvTasksTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems2GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FcdsPartsQty: TdxMemData;
    FJobID: Integer;
    FList: TStringList;
    FNewIDS: TStringList;
    FModIDS: TStringList;
    procedure SetJobID(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: Integer read FJobID write SetJobID;
    property memTasks: TdxMemData read FcdsPartsQty write FcdsPartsQty;
    property NewIDs: TStringList read FNewIDS write FNewIDS;
    property ModIDs: TStringList read FModIDS write FModIDS;
  end;

var
  frmJobTasks: TfrmJobTasks;

implementation

uses udmPartsQtyDataEntry;

{$R *.dfm}


procedure TfrmJobTasks.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  qryParts.Close;
  qryTasks.Close;
  qryPaints.Close;
  memTasks.Close;
  FList.Free;
end;

procedure TfrmJobTasks.FormShow(Sender: TObject);
begin
  qryParts.Open;
  qryTasks.Open;
  qryPaints.Open;

  dsGridLayout.DataSet := memTasks;
end;

procedure TfrmJobTasks.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

procedure TfrmJobTasks.tvTasksDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
var
  I: Integer;
begin
  if FList = nil then FList := TStringList.Create;

  FList.Duplicates := dupIgnore;
  FList.Clear;
  FList.Sorted := True;

  with ASender.DataController do
    for I := 0 to FilteredRecordCount - 1 do
      FList.Add(DisplayTexts[FilteredRecordIndex[I], tvTasksPartID.Index]);
end;

procedure TfrmJobTasks.tvTasksTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems2GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  AText := 'Parts: '+IntToStr(FList.Count);
end;

end.
