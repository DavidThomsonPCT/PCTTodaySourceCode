unit ufrmFixConstruction;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar, cxCheckBox,
  cxGridBandedTableView, cxGridDBBandedTableView, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.AppEvnts, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.Win.ADODB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.StdCtrls, cxContainer, cxMemo;

type
  TfrmFixConstruction = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    dsJobs: TDataSource;
    dsDetails: TDataSource;
    pnlJobs: TJvCaptionPanel;
    grdJobs: TcxGrid;
    tvJobs: TcxGridDBTableView;
    tvJobsJobID: TcxGridDBColumn;
    tvJobsJobNum: TcxGridDBColumn;
    tvJobsPart: TcxGridDBColumn;
    tvJobsNumOfConstructionTypes: TcxGridDBColumn;
    tvJobsJob_Name: TcxGridDBColumn;
    lvJobs: TcxGridLevel;
    Splitter1: TSplitter;
    pnlMain: TPanel;
    pnlDetails: TJvCaptionPanel;
    pnlSQL: TJvCaptionPanel;
    Splitter2: TSplitter;
    grdDetails: TcxGrid;
    btvDetails: TcxGridDBBandedTableView;
    btvDetailsJobID: TcxGridDBBandedColumn;
    btvDetailsJobNumPart: TcxGridDBBandedColumn;
    btvDetailsManufID: TcxGridDBBandedColumn;
    btvDetailsPartID: TcxGridDBBandedColumn;
    btvDetailsTask_ID: TcxGridDBBandedColumn;
    btvDetailsTotalQty: TcxGridDBBandedColumn;
    btvDetailsCompletedQty: TcxGridDBBandedColumn;
    btvDetailsConstructionType: TcxGridDBBandedColumn;
    btvDetailsDepartment: TcxGridDBBandedColumn;
    btvDetailsPart: TcxGridDBBandedColumn;
    btvDetailsTask_Type: TcxGridDBBandedColumn;
    btvDetailsChangelogID: TcxGridDBBandedColumn;
    btvDetailsOldValue: TcxGridDBBandedColumn;
    btvDetailsNewValue: TcxGridDBBandedColumn;
    btvDetailsLoggedInBy: TcxGridDBBandedColumn;
    btvDetailsLoggedInDate: TcxGridDBBandedColumn;
    lvDetails: TcxGridLevel;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnFixIt: TButton;
    mSQL: TcxMemo;
    btvDetailsTotalPartQty: TcxGridDBBandedColumn;
    qryJobs: TFDQuery;
    qryDetails: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btvDetailsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure pnlSQLButtonClick(Sender: TObject; Button: TJvCapBtnStyle);
    procedure btnFixItClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFixConstruction: TfrmFixConstruction;

implementation

uses uGasBinder, udmFixConstruction;

{$R *.dfm}

procedure TfrmFixConstruction.btnFixItClick(Sender: TObject);
var
  i, RecIdx : integer;
  sManufID, sChangelogID, sPartID, sJobID : String;
  slList: TStringList;
  j: Integer;
begin
  inherited;
  if btvDetails.Controller.SelectedRecordCount = 0 then Exit;

  slList := TStringList.Create;
  slList.Sorted := True;
  slList.Duplicates := dupIgnore;
  pnlDetails.Height := 350;

  mSQL.Lines.Clear;
  Screen.Cursor := crSQLWait;
  try
    for i := 0 to btvDetails.Controller.SelectedRecordCount - 1 do
    begin      RecIdx := btvDetails.Controller.SelectedRecords[i].RecordIndex;      sManufID := VarToStr(btvDetails.DataController.GetValue(RecIdx, btvDetailsManufID.Index));      sChangelogID := VarToStr(btvDetails.DataController.GetValue(RecIdx, btvDetailsChangelogID.Index));      sPartID := VarToStr(btvDetails.DataController.GetValue(RecIdx, btvDetailsPartID.Index));      sJobID := VarToStr(btvDetails.DataController.GetValue(RecIdx, btvDetailsJobID.Index));      if Length(sManufID) <> 0 then      begin        slList.Append('DELETE FROM Manuf_Task_Quantities WHERE ManufID = '+sManufID);      end;
    end;
    for i := 0 to btvDetails.Controller.SelectedRecordCount - 1 do
    begin      RecIdx := btvDetails.Controller.SelectedRecords[i].RecordIndex;      sManufID := VarToStr(btvDetails.DataController.GetValue(RecIdx, btvDetailsManufID.Index));      sChangelogID := VarToStr(btvDetails.DataController.GetValue(RecIdx, btvDetailsChangelogID.Index));      sPartID := VarToStr(btvDetails.DataController.GetValue(RecIdx, btvDetailsPartID.Index));      sJobID := VarToStr(btvDetails.DataController.GetValue(RecIdx, btvDetailsJobID.Index));      if Length(sChangelogID) <> 0 then      begin        slList.Append('DELETE FROM ChangeLog_MfgQuantities WHERE ID = '+sChangelogID);      end;
    end;    mSQL.Lines.Append('');

    for i := 0 to btvDetails.Controller.SelectedRecordCount - 1 do
    begin      RecIdx := btvDetails.Controller.SelectedRecords[i].RecordIndex;      sManufID := VarToStr(btvDetails.DataController.GetValue(RecIdx, btvDetailsManufID.Index));      sChangelogID := VarToStr(btvDetails.DataController.GetValue(RecIdx, btvDetailsChangelogID.Index));      sPartID := VarToStr(btvDetails.DataController.GetValue(RecIdx, btvDetailsPartID.Index));      sJobID := VarToStr(btvDetails.DataController.GetValue(RecIdx, btvDetailsJobID.Index));      if Length(sPartID) <> 0 then      begin        slList.Append('DELETE FROM _MfgPartsQty WHERE JobID = '+sJobID+' AND PartID = '+sPartID );
      end;
    end;    for j := 0 to slList.Count - 1 do    begin      mSQL.Lines.Append(slList[j]);

    end;  finally
    slList.Free;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmFixConstruction.btvDetailsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmFixConstruction.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmFixConstruction.FormShow(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  qryJobs.Close;
  qryJobs.Open();

  qryDetails.Close;
  qryDetails.Open();
  Screen.Cursor := crDefault;
end;

procedure TfrmFixConstruction.pnlSQLButtonClick(Sender: TObject;
  Button: TJvCapBtnStyle);
begin
  inherited;
  if Button = capMin then pnlDetails.Height := 704;
  if Button = capMax then pnlDetails.Height := 350;
end;

end.

