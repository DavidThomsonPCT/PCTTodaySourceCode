unit ufrmSimilarItems;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, DB,
  ADODB, ExtCtrls, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGrid, StdCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, cxDBData, dxSkinsCore, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations;

type
  TfrmSimilarItems = class(TForm)
    lblSimilarItem: TLabel;
    grdSimilarItemsDBTableView1: TcxGridDBTableView;
    grdSimilarItemsLevel1: TcxGridLevel;
    grdSimilarItems: TcxGrid;
    pnlButtonPanel: TPanel;
    grdSimilarItemsDBTableView1Name: TcxGridDBColumn;
    btnNo: TButton;
    procedure grdSimilarItemsDBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    pStrSelectedName: PString;
  public
    { Public declarations }
    procedure LoadForm(stlstContractors: TStrings; pStrSentCurrentName: PString; stTable, stField: String);
  end;

var
  frmSimilarItems: TfrmSimilarItems;
implementation

uses ufrmLeadsDataEntry, uHandleQuotes, ufrmLeads, udmLeads;

{$R *.dfm}

procedure TfrmSimilarItems.grdSimilarItemsDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  RecordID: Integer;
  SelectedContractor: String;
begin
  RecordID:= grdSimilarItemsDBTableView1.Controller.SelectedRecords[0].RecordIndex;
  SelectedContractor:= grdSimilarItemsDBTableView1.DataController.GetValue(RecordID, grdSimilarItemsDBTableView1Name.Index);
  pStrSelectedName^ := SelectedContractor;
  Close;
end;

procedure TfrmSimilarItems.LoadForm(stlstContractors: TStrings;
          pStrSentCurrentName: PString; stTable, stField: String);
var
  i: Integer;
  strStatement: String;
begin
  grdSimilarItemsDBTableView1Name.DataBinding.FieldName:= stField;
  grdSimilarItemsDBTableView1Name.Caption:= 'Name';
  pStrSelectedName:= pStrSentCurrentName;
  strStatement:= 'SELECT ' + stField + ' FROM ' + stTable + ' WHERE ' + stField
                  + ' = ''' + HandleQuotes(stlstContractors[0]) + '''';
  for I := 1 to stlstContractors.Count - 1 do    // Iterate
  begin
    strStatement:= strStatement + ' or ' + stField + ' = ''' + HandleQuotes(stlstContractors[i]) + '''';
  end;    // for
  with dmLeads.qryExtraQry do
  begin
    SQL.Clear;
    SQL.Add(strStatement);
    Open;
  end;    // with
end;

procedure TfrmSimilarItems.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  dmLeads.qryExtraQry.Close;
  pStrSelectedName:= nil;
end;

end.
