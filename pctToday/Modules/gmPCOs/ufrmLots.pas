unit ufrmLots;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxCurrencyEdit, cxTextEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, PCTExpandAll, PCTCollapseAll, cxCheckBox, PCTResetGrid,
  PCTRefreshButton,cxVariants, cxDataUtils, cxCalendar, cxContainer, cxLabel,
  System.UITypes, System.StrUtils;

type
  TfrmLots = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnSelectAll: TButton;
    tvLots: TcxGridDBTableView;
    lvLots: TcxGridLevel;
    grdLots: TcxGrid;
    datLots: TFDQuery;
    dsLots: TDataSource;
    tvLotsID: TcxGridDBColumn;
    tvLotsJobNum: TcxGridDBColumn;
    tvLotsPart: TcxGridDBColumn;
    tvLotsProjectName: TcxGridDBColumn;
    tvLotsLot_Num: TcxGridDBColumn;
    tvLotsPlan: TcxGridDBColumn;
    tvLotsPCONumber: TcxGridDBColumn;
    tvLotsPCOID: TcxGridDBColumn;
    tvLotsStage: TcxGridDBColumn;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    datLotsID: TFMTBCDField;
    datLotsJobNum: TFloatField;
    datLotsPart: TWideStringField;
    datLotsProjectName: TStringField;
    datLotsLot_Num: TWideStringField;
    datLotsPlan: TStringField;
    datLotsPCONumber: TIntegerField;
    datLotsPCOID: TIntegerField;
    datLotsStage: TStringField;
    ToolButton2: TToolButton;
    btnRefresh: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    updPCProductionData: TFDCommand;
    tvLotsShipped: TcxGridDBColumn;
    datLotsShipped: TSQLTimeStampField;
    tvLotspdRelease: TcxGridDBColumn;
    tvLotspd_BuildSequence: TcxGridDBColumn;
    tvLotsCommittedDeliveryDate: TcxGridDBColumn;
    datLotspd_Release: TIntegerField;
    datLotspd_BuildSequence: TFloatField;
    datLotsCommitted_Delivery_Date: TSQLTimeStampField;
    datLotsPCOLoggedBy: TStringField;
    datLotsPCOLoggedDate: TSQLTimeStampField;
    tvLotsPCOLoggedBy: TcxGridDBColumn;
    tvLotsPCOLoggedDate: TcxGridDBColumn;
    tvLotsFinalizedSales: TcxGridDBColumn;
    tvLotsAllSelectionsCompleteDate: TcxGridDBColumn;
    datLotsProjectID: TIntegerField;
    datLotsFinalized_Sales: TSQLTimeStampField;
    datLotsAllSelectionsCompleteDate: TSQLTimeStampField;
    qryHasSelections: TFDQuery;
    lbPCO: TLabel;
    edtComments: TcxTextEdit;
    datLotsUpdated: TBooleanField;
    tvLotsProjectID: TcxGridDBColumn;
    tvLotsUpdated: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvLotsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvLotsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnSelectAllClick(Sender: TObject);
    procedure tvLotsDblClick(Sender: TObject);
  private
    FProjectID: integer;
    FPCOID: integer;
    FPCONumber: integer;
    FUserID: string;
    FAllowAssign: boolean;
    iToBeChangeCount: Integer;
    procedure GetLotData;
    procedure UpdateLots;
    function AssignmentConfirmation: Boolean;
    function HasSelections(const aJobID: integer; var aJobNum: integer): boolean;
    function GoodToAssign(): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property PCOID: integer read FPCOID write FPCOID;
    property PCONumber: integer read FPCONumber write FPCONumber;
    property UserID: string read FUserID write FUserID;
    property AllowAssign: boolean read FAllowAssign write FAllowAssign;
  end;

var
  frmLots: TfrmLots;

implementation

{$R *.dfm}

uses udmPCOs, uGridOperations, ufrmLotAssignmentConfirmation, ufrmLotProcessingInformation; //, ufrmLotPCO

function TfrmLots.AssignmentConfirmation: Boolean;
var
  iTotal, iComplete, iFinalized, iShipped: integer;
  iRow: integer;
  sValue: String;
  frmLotAssignmentConfirmation: TfrmLotAssignmentConfirmation;
begin
  Result := False;
  iTotal := tvLots.DataController.FilteredRecordCount;
  iComplete := 0;
  iFinalized := 0;
  iShipped := 0;
  with tvLots.DataController do
  begin
    for iRow := 0 to FilteredRecordCount - 1 do
    begin
      sValue := VarToStr(DisplayTexts[FilteredRecordIndex[iRow], 12]);    //tvLotsShipped
      if Length(sValue) > 0 then Inc(iShipped);

      sValue := VarToStr(DisplayTexts[FilteredRecordIndex[iRow], 15]);    //tvLotsFinalizedSales
      if Length(sValue) > 0 then Inc(iFinalized);

      sValue := VarToStr(DisplayTexts[FilteredRecordIndex[iRow], 16]);    //tvLotsAllSelectionsCompleteDate
      if Length(sValue) > 0 then Inc(iComplete);
    end;
  end;

  frmLotAssignmentConfirmation := TfrmLotAssignmentConfirmation.Create(self);
  try
    frmLotAssignmentConfirmation.ProjectID := FProjectID;
    frmLotAssignmentConfirmation.PCONumber := FPCONumber;
    frmLotAssignmentConfirmation.Total := iTotal;
    frmLotAssignmentConfirmation.Shipped := iShipped;
    frmLotAssignmentConfirmation.Finalized := iFinalized;
    frmLotAssignmentConfirmation.Complete := iComplete;
    frmLotAssignmentConfirmation.ShowModal;
  finally
    if frmLotAssignmentConfirmation.ModalResult = mrYes then Result := True;
    frmLotAssignmentConfirmation.Release;
  end;
end;

procedure TfrmLots.btnSelectAllClick(Sender: TObject);
var
  iRow, FJobNum: integer;
begin
  iToBeChangeCount := 0;
//  if AssignmentConfirmation then
  if GoodToAssign then
  begin
    datLots.DisableControls;
    with tvLots.DataController do
    begin
      for iRow := 0 to FilteredRecordCount - 1 do
      begin
        if datLots.Locate('ID',DisplayTexts[FilteredRecordIndex[iRow], 0],[]) then
        begin
          if HasSelections(datLots.FieldByName('ID').AsInteger,FJobNum) then
          begin
            MessageDlg('Job#: '+IntToStr(FJobNUm)+' has Lot Selections.'+#13+#10+'Cannot assign new PCO#.', mtError, [mbOK], 0);
          end
          else
          begin
            datLots.Edit;
            datLots.FieldByName('PCONumber').AsInteger := FPCONumber;
            datLots.FieldByName('PCOID').AsInteger := FPCOID;
            datLots.FieldByName('PCOLoggedBy').AsString := FUserID;
            datLots.FieldByName('PCOLoggedDate').AsDateTime := Now;
            datLots.FieldByName('Updated').AsBoolean := True;
            datLots.Post;
            Inc(iToBeChangeCount);
          end;
        end;
      end;
    end;

    if datLots.State in [dsInsert, dsEdit] then datLots.Post;
    begin
      UpdateLots;
      GetLotData;
      tvLots.DataController.Groups.FullExpand;
    end;

    MessageDlg(IntToStr(iToBeChangeCount) +' Lots changed.', mtError, [mbOK], 0);
  end
  else
    MessageDlg('Stage has advanced too far for PCO to be changed.'+#13+#10+'Please see IT.', mtError, [mbOK], 0);

  datLots.EnableControls;
  tvLots.Controller.FocusedRowIndex := 0;
end;

procedure TfrmLots.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmLots.FormShow(Sender: TObject);
begin
  btnSelectAll.Visible := FAllowAssign;
  lbPCO.Visible := FAllowAssign;
  edtComments.Visible := FAllowAssign;

  btnSelectAll.Caption := 'Assign Lots to PCO # '+IntToStr(FPCONumber);

  tvLots.DataController.Filter.BeginUpdate;
  try
    tvLots.DataController.Filter.Root.Clear;
    tvLots.DataController.Filter.Root.AddItem(tvLotsPCONumber, foEqual, FPCONumber, IntToStr(FPCONumber));
  finally
    tvLots.DataController.Filter.Active := True;
    tvLots.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvLots);

  GetLotData;

  tvLots.DataController.Groups.FullExpand;
end;

procedure TfrmLots.GetLotData;
begin
  Screen.Cursor := crSQLWait;
  datLots.DisableControls;
  datLots.Close;
  datLots.ParamByName('ProjectID').AsInteger := FProjectID;
  datLots.Open();

  datLots.EnableControls;
  Screen.Cursor := crDefault;
end;

function TfrmLots.GoodToAssign: boolean;
begin
  Result := True;
  datLots.DisableControls;
  with tvLots.DataController do
  begin
    for var iRow := 0 to FilteredRecordCount - 1 do
    begin
      if datLots.Locate('Stage',DisplayTexts[FilteredRecordIndex[iRow], 6],[]) then
      begin
        if not((ContainsText(datLots.FieldByName('Stage').AsString,'1 - Unreleased')) or
            (ContainsText(datLots.FieldByName('Stage').AsString,'2 - Released'))) then
        begin
          Result := False;
          break;
        end;
      end;
    end;
  end;
  datLots.EnableControls;
end;

function TfrmLots.HasSelections(const aJobID: integer;
  var aJobNum: integer): boolean;
begin
  Result := False;
  aJobNum := 0;
  qryHasSelections.Close;
  qryHasSelections.ParamByName('JobID').AsInteger := aJobID;
  qryHasSelections.Open();
  if qryHasSelections.RecordCount = 1 then
  begin
    Result := True;
    aJobNum := qryHasSelections.FieldByName('JobNum').AsInteger;
  end;
  qryHasSelections.Close;
end;

procedure TfrmLots.tvLotsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLots.tvLotsDblClick(Sender: TObject);
var
//  frmLotPCO: TfrmLotPCO;
  iRecordID: integer;
  sJobID: String;
  frmLotProcessingInformation: TfrmLotProcessingInformation;
begin
  inherited;
  if tvLots.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvLots.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvLots.DataController.GetValue(iRecordID, tvLotsID.Index));
  Screen.Cursor := crSQLWait;

  frmLotProcessingInformation := TfrmLotProcessingInformation.Create(Self);
  try
    frmLotProcessingInformation.JobID := StrToIntDef(sJobID,0);
    frmLotProcessingInformation.UserID := FUserID;
    frmLotProcessingInformation.ShowModal;
  finally
    frmLotProcessingInformation.Release;
  end;
  Screen.Cursor := crDefault;

//  Screen.Cursor := crSQLWait;
//  if tvLots.Controller.SelectedRecordCount < 1 then exit;
//
//  iRecordID := tvLots.Controller.SelectedRecords[0].RecordIndex;
//  sJobID := VarToStr(tvLots.DataController.GetValue(iRecordID, tvLotsID.Index));
//
//  frmLotPCO := TfrmLotPCO.Create(Self);
//  try
//    frmLotPCO.JobID := StrToIntDef(sJobID,0);
//    frmLotPCO.UserID := FUserID;
//    frmLotPCO.ShowModal;
//  finally
//    frmLotPCO.Release;
//    GetLotData;
//  end;
//  Screen.Cursor := crDefault;
end;

procedure TfrmLots.tvLotsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmLots.UpdateLots;
begin
  datLots.DisableControls;
  datLots.Filter := 'Updated = True';
  datLots.Filtered := True;
  datLots.First;
  while not datLots.eof do
  begin
    if (datLots.FieldByName('PCOID').AsInteger = FPCOID) then
    begin
      updPCProductionData.ParamByName('JobID').AsInteger := datLots.FieldByName('ID').AsInteger;
      updPCProductionData.ParamByName('PCOID').AsInteger := datLots.FieldByName('PCOID').AsInteger;
      updPCProductionData.ParamByName('UserID').AsString := FUserID;
      updPCProductionData.ParamByName('Comments').AsString := edtComments.Text;
      updPCProductionData.Execute();
    end;
    datLots.Next;
  end;
  datLots.Filtered := False;
  datLots.Close;
  datLots.ParamByName('ProjectID').AsInteger := FProjectID;
  datLots.Open();
  datLots.EnableControls;
end;

end.
