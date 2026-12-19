unit ufrmSalesRepChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, System.StrUtils,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxDBLookupComboBox, cxTextEdit, cxCalendar, ToolWin,
  ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.UITypes,
  dxScrollbarAnnotations, System.Actions, Vcl.ActnList, cxCurrencyEdit,
  dxUIAClasses;

type
  TfrmSalesRepChangeLog = class(TForm)
    tvChange: TcxGridDBTableView;
    lvChange: TcxGridLevel;
    grdChange: TcxGrid;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    datChangeLog: TADODataSet;
    dsChangeLog: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    tvChangeID: TcxGridDBColumn;
    tvChangeContractorID: TcxGridDBColumn;
    tvChangeProductLine: TcxGridDBColumn;
    tvChangeSalesRep: TcxGridDBColumn;
    tvChangeLoggedBy: TcxGridDBColumn;
    tvChangeLoggedDate: TcxGridDBColumn;
    tvChangeReason: TcxGridDBColumn;
    cxReadOnly: TcxStyle;
    updContractorSaleRep: TADOCommand;
    qryAppSalesReps: TADODataSet;
    dsSalesReps: TDataSource;
    qryDSSalesReps: TADODataSet;
    qryWCSalesReps: TADODataSet;
    qryCabSalesReps: TADODataSet;
    updContractorProductLine: TADOCommand;
    pnlProductLine: TPanel;
    srProductLines: TcxStyleRepository;
    styAdmin: TcxStyle;
    qryCFSalesReps: TADODataSet;
    qryLastAssigned: TADODataSet;
    updLastAssigned: TADOCommand;
    procedure tvChangeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure FormShow(Sender: TObject);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure tvChangeProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FContractorID: integer;
    FProductLine: String;
    FUserID: String;
    procedure SetContractorID(const Value: integer);
    procedure SetProductLine(const Value: String);
    procedure GetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property ProductLine: String read FProductLine write SetProductLine;
    property UserID: String read FUserID write GetUserID;
  end;

var
  frmSalesRepChangeLog: TfrmSalesRepChangeLog;

implementation

uses udmLeads, ugasBinder, udmgasBinder, ufrmLeadsDataEntry;

{$R *.dfm}

procedure TfrmSalesRepChangeLog.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datChangeLog.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datChangeLog.Post
    else
      datChangeLog.Cancel;
  end;
end;

procedure TfrmSalesRepChangeLog.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  qryLastAssigned.Close;
  qryLastAssigned.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryLastAssigned.Open;

  if (FProductLine = 'Solid Surface') or
      (FProductLine = 'Counter / Floor') or
       (FProductLine = 'Tile') or
        (FProductLine = 'Wood') or
         (FProductLine = 'Carpet') then
    FProductLine := 'CF';

  if FProductLine = 'Cabinets' then
  begin
    qryCabSalesReps.Close;
    dsSalesReps.DataSet := qryCabSalesReps;
    qryCabSalesReps.Open;
    pnlProductLine.Caption := FProductLine;
    pnlProductLine.Color := gasBinder.styCabinets.Color;
  end;

  if FProductLine = 'Appliance' then
  begin
    qryAppSalesReps.Close;
    dsSalesReps.DataSet := qryAppSalesReps;
    qryAppSalesReps.Open;
    pnlProductLine.Caption := FProductLine;
    pnlProductLine.Color := gasBinder.styAppliance.Color;
  end;

  if FProductLine = 'CF' then
  begin
    qryCFSalesReps.Close;
    dsSalesReps.DataSet := qryCFSalesReps;
    qryCFSalesReps.Open;
    pnlProductLine.Caption := FProductLine;
    pnlProductLine.Color := gasBinder.styFlooring.Color;
  end;

//  if FProductLine = 'Solid Surface' then
//  begin
//    qryCFSalesReps.Close;
//    dsSalesReps.DataSet := qryCFSalesReps;
//    qryCFSalesReps.Open;
//    pnlProductLine.Caption := FProductLine;
//    pnlProductLine.Color := stySolidSurface.Color;
//  end;
//
//  if FProductLine = 'Flooring' then
//  begin
//    qryCFSalesReps.Close;
//    dsSalesReps.DataSet := qryCFSalesReps;
//    qryCFSalesReps.Open;
//    pnlProductLine.Caption := FProductLine;
//    pnlProductLine.Color := styFloor.Color;
//  end;
//
//  if FProductLine = 'Tile' then
//  begin
//    qryCFSalesReps.Close;
//    dsSalesReps.DataSet := qryCFSalesReps;
//    qryCFSalesReps.Open;
//    pnlProductLine.Caption := FProductLine;
//    pnlProductLine.Color := styTile.Color;
//  end;
//
//  if FProductLine = 'Wood' then
//  begin
//    qryCFSalesReps.Close;
//    dsSalesReps.DataSet := qryCFSalesReps;
//    qryCFSalesReps.Open;
//    pnlProductLine.Caption := FProductLine;
//    pnlProductLine.Color := styWood.Color;
//  end;
//
//  if FProductLine = 'Carpet' then
//  begin
//    qryCFSalesReps.Close;
//    dsSalesReps.DataSet := qryCFSalesReps;
//    qryCFSalesReps.Open;
//    pnlProductLine.Caption := FProductLine;
//    pnlProductLine.Color := styCarpet.Color;
//  end;

  if FProductLine = 'Design Service' then
  begin
    qryDSSalesReps.Close;
    dsSalesReps.DataSet := qryDSSalesReps;
    qryDSSalesReps.Open;
    pnlProductLine.Caption := FProductLine;
    pnlProductLine.Color := gasBinder.styDesign.Color;
  end;

  if FProductLine = 'Window Covering' then
  begin
    qryWCSalesReps.Close;
    dsSalesReps.DataSet := qryWCSalesReps;
    qryWCSalesReps.Open;
    pnlProductLine.Caption := FProductLine;
    pnlProductLine.Color := gasBinder.styWindow.Color;
  end;

  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('ContractorID').Value := FContractorID;
  datChangeLog.Open;

  tvChange.DataController.Filter.Root.Clear;
  tvChange.DataController.Filter.BeginUpdate;
  try
    tvChange.DataController.Filter.Root.AddItem(tvChangeProductLine, foEqual, FProductLine,FProductLine);
  finally
    tvChange.DataController.Filter.Active := True;
    tvChange.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmSalesRepChangeLog.GetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmSalesRepChangeLog.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmSalesRepChangeLog.SetProductLine(const Value: String);
begin
  FProductLine := Value;
end;

procedure TfrmSalesRepChangeLog.tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmSalesRepChangeLog.tvChangeColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmSalesRepChangeLog.tvChangeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSalesRepChangeLog.tvChangeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChange.Controller.FocusedRowIndex = -1) and
    ((AItem = tvChangeSalesRep) or (AItem = tvChangeReason))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmSalesRepChangeLog.tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmSalesRepChangeLog.tvChangeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvChange.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmSalesRepChangeLog.tvChangeProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[Aitem.Index]));
  if (ContainsText(ProductLine, 'Design Service')) then aStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinets')) then aStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Counter / Floor')) then aStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'CF')) then aStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then aStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then aStyle := gasBinder.styWindow;
end;

procedure TfrmSalesRepChangeLog.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
end;

procedure TfrmSalesRepChangeLog.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
end;

procedure TfrmSalesRepChangeLog.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datChangeLog.Active and (datChangeLog.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSalesRepChangeLog.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updContractorSaleRep.Parameters.ParamByName('ContractorID').Value := DataSet.FieldByName('ContractorID').AsInteger;
  updContractorSaleRep.Parameters.ParamByName('ProductLine').Value := DataSet.FieldByName('ProductLine').AsString;
  updContractorSaleRep.Parameters.ParamByName('SalesRep').Value := DataSet.FieldByName('SalesRep').AsString;
  updContractorSaleRep.Execute;

  updContractorProductLine.Parameters.ParamByName('ID').Value := DataSet.FieldByName('ID').AsInteger;
  updContractorProductLine.Parameters.ParamByName('ProductLine').Value := FProductLine;
  updContractorProductLine.Parameters.ParamByName('ContractorID').Value := DataSet.FieldByName('ContractorID').AsInteger;
  updContractorProductLine.Parameters.ParamByName('SalesRep').Value := DataSet.FieldByName('SalesRep').AsString;
  updContractorProductLine.Execute;

  if qryLastAssigned.RecordCount = 1 then
  begin
    updLastAssigned.Parameters.ParamByName('ContractorID').Value := qryLastAssigned.FieldByName('ContractorID').AsInteger;
    updLastAssigned.Parameters.ParamByName('SalesRep').Value := qryLastAssigned.FieldByName('SalesRep').AsString;
    updLastAssigned.Parameters.ParamByName('LastDate').Value := Now; //qryLastAssigned.FieldByName('LoggedDate').AsDateTime;
    updLastAssigned.Execute;
  end;
end;

procedure TfrmSalesRepChangeLog.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('ProductLine').AsString := FProductLine;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

end.
