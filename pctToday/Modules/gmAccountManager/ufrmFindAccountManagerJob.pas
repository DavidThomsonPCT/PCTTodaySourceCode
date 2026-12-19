unit ufrmFindAccountManagerJob;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, Grids, ExtCtrls, Buttons,
  Provider, DBClient, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxStyles, cxCustomData, System.StrUtils,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridTableView,
  cxGridCustomTableView, cxGridDBTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  cxCalendar, dxScrollbarAnnotations, cxCurrencyEdit, cxHyperLinkEdit, cxMemo,
  PCTExpandAll, PCTCollapseAll, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton,
  Vcl.ToolWin, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmFindAccountManagerJob = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
    dsJob: TDataSource;
    btnOk: TButton;
    btnCancel: TButton;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvJobID: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvJobNumPart: TcxGridDBColumn;
    tvJob_Name: TcxGridDBColumn;
    tvFloorID: TcxGridDBColumn;
    tvContractor: TcxGridDBColumn;
    tvJob_Location: TcxGridDBColumn;
    tvCabinetJobStage: TcxGridDBColumn;
    Panel1: TPanel;
    Label2: TLabel;
    edtMTO: TEdit;
    tvJobFolderLink: TcxGridDBColumn;
    tvProductLine: TcxGridDBColumn;
    tvProductLineID: TcxGridDBColumn;
    tvDescription: TcxGridDBColumn;
    tvStage: TcxGridDBColumn;
    tvStageDate: TcxGridDBColumn;
    tvAccountManagerNotes: TcxGridDBColumn;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    tvStageAmount: TcxGridDBColumn;
    tvSalesRep: TcxGridDBColumn;
    qryJob: TFDQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure edtMTOEnter(Sender: TObject);
    procedure edtMTOExit(Sender: TObject);
    procedure edtMTOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProductLineStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    FFloorID: Integer;
    FJobID: Integer;
    FProductLineID : integer;
  public
    { Public declarations }
  end;

function FindAccountManagerJob(AArgs: String;
  var aFloorID, aJobID, aProductLineID: integer): Boolean;

implementation

{$R *.dfm}

uses udmAccountManager, ugasBinder, uGridOperations;

function FindAccountManagerJob(AArgs: String;
  var aFloorID, aJobID, aProductLineID: integer): Boolean;
var
  frmFindAccountManagerJob: TfrmFindAccountManagerJob;
begin
  Result := false;
  aFloorID := 0;
  aJobID := 0;
  aProductLineID := 0;

  frmFindAccountManagerJob := TfrmFindAccountManagerJob.Create(Application);
  with frmFindAccountManagerJob do
  begin
    edtMTO.Text := aArgs;
    try
      qryJob.Close;
      qryJob.ParamByName('SEARCH').Value := edtMTO.Text;
      qryJob.Open;
//      if qryJob.RecordCount = 1 then
//      begin
//        aFloorID := qryJob.FieldByName('FloorID').AsInteger;
//        aJobID := qryJob.FieldByName('JobID').AsInteger;
//        aProductLineID := qryJob.FieldByName('ProductLineID').AsInteger;
//        Result := true;
//      end
//      else
      begin
        btnOK.Enabled := qryJob.RecordCount > 0;
        if ShowModal = mrOk then
        begin
          aFloorID := FFloorID;
          aJobID := FJobID;
          aProductLineID := FProductLineID;
          Result := True;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindAccountManagerJob.tvDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmFindAccountManagerJob.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobFolderLink then AAllow := True;
end;

procedure TfrmFindAccountManagerJob.tvProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := (ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmFindAccountManagerJob.edtMTOEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindAccountManagerJob.edtMTOExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindAccountManagerJob.edtMTOKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryJob.Close;
    qryJob.ParamByName('SEARCH').Value := edtMTO.Text;
    qryJob.Open;
    if (qryJob.RecordCount > 0) then grd.SetFocus;
    btnOK.Enabled := qryJob.RecordCount > 0;
  end;
end;

procedure TfrmFindAccountManagerJob.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryJob.Active then qryJob.Close;
end;

procedure TfrmFindAccountManagerJob.FormShow(Sender: TObject);
begin
  SaveGridToRegistry(tv);
end;

procedure TfrmFindAccountManagerJob.btnOkClick(Sender: TObject);
var
  iRecordID : integer;
begin
  iRecordID := tv.Controller.SelectedRecords[0].RecordIndex;
  FFloorID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvFloorID.Index)),0);
  FJobID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvJobID.Index)),0);
  FProductLineID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvProductLineID.Index)),0);

  ModalResult := mrOk;
end;

end.
