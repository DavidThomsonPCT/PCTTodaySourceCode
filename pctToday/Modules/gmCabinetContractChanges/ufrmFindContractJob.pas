unit ufrmFindContractJob;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, Grids, ExtCtrls, Buttons, System.UITypes,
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
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses;

type
  TfrmFindContractJob = class(TForm)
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
    tvContractor: TcxGridDBColumn;
    tvJob_Location: TcxGridDBColumn;
    Panel1: TPanel;
    Label2: TLabel;
    edtJobNumber: TEdit;
    tvJobFolderLink: TcxGridDBColumn;
    tvStage: TcxGridDBColumn;
    tvStageDate: TcxGridDBColumn;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    tvStageAmount: TcxGridDBColumn;
    qryJob: TFDQuery;
    tvSalesRep: TcxGridDBColumn;
    tvApprovedSales: TcxGridDBColumn;
    tvFinalizedSales: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure edtJobNumberEnter(Sender: TObject);
    procedure edtJobNumberExit(Sender: TObject);
    procedure edtJobNumberKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProductLineStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    FJobID: Integer;
  public
    { Public declarations }
  end;

function FindContractJob(AArgs: String; var aJobID: integer): Boolean;

implementation

{$R *.dfm}

uses udmCabinetContractChanges, ugasBinder, uGridOperations;

function FindContractJob(AArgs: String; var aJobID: integer): Boolean;
var
  frmFindContractJob: TfrmFindContractJob;
begin
  Result := false;
  aJobID := 0;

  frmFindContractJob := TfrmFindContractJob.Create(Application);
  with frmFindContractJob do
  begin
    edtJobNumber.Text := aArgs;
    try
      qryJob.Close;
      qryJob.ParamByName('SEARCH').Value := edtJobNumber.Text;
      qryJob.Open;
//      if qryJob.RecordCount = 1 then
//      begin
//        aJobID := qryJob.FieldByName('JobID').AsInteger;
//        Result := true;
//      end
//      else
      begin
        btnOK.Enabled := qryJob.RecordCount > 0;
        if ShowModal = mrOk then
        begin
          aJobID := FJobID;
          Result := True;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindContractJob.tvDblClick(Sender: TObject);
var
  iRecordID : integer;
  sPart : string;
begin
  iRecordID := tv.Controller.SelectedRecords[0].RecordIndex;
  FJobID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvJobID.Index)),0);
  sPart := VarToStr(tv.DataController.GetValue(iRecordID, tvPart.Index));

  if (ContainsText(sPart,'CC')) or (ContainsText(sPart,'R')) then
  begin
    ModalResult := mrOk;
  end;
end;

procedure TfrmFindContractJob.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobFolderLink then AAllow := True;
end;

procedure TfrmFindContractJob.tvProductLineStylesGetContentStyle(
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

procedure TfrmFindContractJob.edtJobNumberEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindContractJob.edtJobNumberExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindContractJob.edtJobNumberKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryJob.Close;
    qryJob.ParamByName('SEARCH').Value := edtJobNumber.Text;
    qryJob.Open;
    if (qryJob.RecordCount > 0) then grd.SetFocus;
    btnOK.Enabled := qryJob.RecordCount > 0;
  end;
end;

procedure TfrmFindContractJob.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryJob.Active then qryJob.Close;
end;

procedure TfrmFindContractJob.FormShow(Sender: TObject);
begin
  SaveGridToRegistry(tv);
end;

procedure TfrmFindContractJob.btnOkClick(Sender: TObject);
var
  iRecordID : integer;
  sPart : string;
begin
  iRecordID := tv.Controller.SelectedRecords[0].RecordIndex;
  FJobID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvJobID.Index)),0);
  sPart := VarToStr(tv.DataController.GetValue(iRecordID, tvPart.Index));

  if (ContainsText(sPart,'CC')) or (ContainsText(sPart,'R')) then
  begin
    MessageDlg('Cannot select CC or R Jobs.', mtWarning, [mbOK], 0);
    ModalResult := mrCancel;
  end
  else
    ModalResult := mrOk;
end;

end.
