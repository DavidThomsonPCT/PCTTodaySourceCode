unit ufrmLotPCO;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  PCTExpandAll, PCTCollapseAll, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxLabel, cxTextEdit, cxDBEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit,
  cxCalendar, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxHyperLinkEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, System.StrUtils,
  Vcl.StdCtrls, cxMemo, System.UITypes;

type
  TfrmLotPCO = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtLotNum: TcxDBTextEdit;
    edtPlan: TcxDBTextEdit;
    datProductionData: TFDQuery;
    dsProductionData: TDataSource;
    cxLabel6: TcxLabel;
    edtPCOLoggedBy: TcxDBTextEdit;
    edtPCOLoggedDate: TcxDBDateEdit;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cbPCOID: TcxDBLookupComboBox;
    qryPCONumbers: TFDQuery;
    dsPCONumbers: TDataSource;
    qryPCOs: TFDQuery;
    dsPCOs: TDataSource;
    grdPCOs: TcxGrid;
    tvPCOs: TcxGridDBTableView;
    tvPCOsID: TcxGridDBColumn;
    tvPCOsProjectID: TcxGridDBColumn;
    tvPCOsProjectName: TcxGridDBColumn;
    tvPCOsBuilder: TcxGridDBColumn;
    tvPCOsPCONumber: TcxGridDBColumn;
    tvPCOsRequestDate: TcxGridDBColumn;
    tvPCOsRequestCompleteDate: TcxGridDBColumn;
    tvPCOsDescription: TcxGridDBColumn;
    tvPCOsCaption1: TcxGridDBColumn;
    tvPCOsCaption2: TcxGridDBColumn;
    tvPCOsCaption3: TcxGridDBColumn;
    tvPCOsCaption4: TcxGridDBColumn;
    tvPCOsCaption5: TcxGridDBColumn;
    tvPCOsCaption6: TcxGridDBColumn;
    tvPCOsCaption7: TcxGridDBColumn;
    tvPCOsLotsAffected: TcxGridDBColumn;
    tvPCOsFolderLink: TcxGridDBColumn;
    tvPCOsCompleteDate: TcxGridDBColumn;
    lvPCOs: TcxGridLevel;
    cxLabel9: TcxLabel;
    edtFinalizedStage: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    cxLabel10: TcxLabel;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    cxLabel13: TcxLabel;
    cxLabel14: TcxLabel;
    edtLateChangeRequestDate: TcxDBDateEdit;
    edtLateChangeCompleteDate: TcxDBDateEdit;
    edtLateChangeRequestBy: TcxDBTextEdit;
    edtLateChangeCompleteBy: TcxDBTextEdit;
    mLateChangeComments: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure UpdateHeadings(const aView: TcxGridDBTableView);
    procedure cbPCOIDPropertiesChange(Sender: TObject);
    procedure edtLateChangeRequestDatePropertiesChange(Sender: TObject);
    procedure edtLateChangeCompleteDatePropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvPCOsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPCOsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FJobID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmLotPCO: TfrmLotPCO;

implementation

{$R *.dfm}

uses udmPCOs;

procedure TfrmLotPCO.acCancelExecute(Sender: TObject);
begin
  datProductionData.Cancel;
end;

procedure TfrmLotPCO.acSaveExecute(Sender: TObject);
begin
  if datProductionData.State in [dsEdit, dsInsert] then datProductionData.Post;
end;

procedure TfrmLotPCO.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datProductionData.Active and (datProductionData.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmLotPCO.cbPCOIDPropertiesChange(Sender: TObject);
begin
  if Length(VarToStr(cbPCOID.Text)) <> 0 then
  begin
    edtPCOLoggedDate.Date := Now;
    edtPCOLoggedBy.Text := FUserID;
  end
  else
  begin
    edtPCOLoggedDate.Clear;
    edtPCOLoggedBy.Clear;
  end;
end;

procedure TfrmLotPCO.edtLateChangeCompleteDatePropertiesChange(Sender: TObject);
begin
  if Length(VarToStr(edtLateChangeCompleteDate.EditingValue)) <> 0 then
  begin
    edtLateChangeCompleteBy.Text := FUserID;
  end
  else
  begin
    edtLateChangeCompleteBy.Clear;
  end;
end;

procedure TfrmLotPCO.edtLateChangeRequestDatePropertiesChange(Sender: TObject);
begin
  if Length(VarToStr(edtLateChangeRequestDate.EditingValue)) <> 0 then
  begin
    edtLateChangeRequestBy.Text := FUserID;
  end
  else
  begin
    edtLateChangeRequestBy.Clear;
  end;
end;

procedure TfrmLotPCO.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProductionData.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datProductionData.Post
    else
      datProductionData.Cancel;
  end;
end;

procedure TfrmLotPCO.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  qryPCONumbers.Close;
  qryPCONumbers.ParamByName('ProjectID').AsInteger :=  qryJobInfo.FieldByName('ProjectID').AsInteger;
  qryPCONumbers.open();

  qryPCOs.Close;
  qryPCOs.ParamByName('ProjectID').AsInteger :=  qryJobInfo.FieldByName('ProjectID').AsInteger;
  qryPCOs.Open();

  datProductionData.Close;
  datProductionData.ParamByName('JobID').AsInteger := FJobID;
  datProductionData.Open();

  UpdateHeadings(tvPCOs);

  ToolBar1.SetFocus;
end;

procedure TfrmLotPCO.tvPCOsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmLotPCO.tvPCOsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmLotPCO.UpdateHeadings(const aView: TcxGridDBTableView);
var
  I: integer;
  iCaption : integer;

  function GetCaption(const aCaption: integer): String;
  var
    DataSet: TFDQuery;
  begin
    Result := '';
    DataSet := TFDQuery.Create(Self);
    try
      DataSet.Name := 'CategoryColumns';
      DataSet.Connection := dmPCOs.conMPCS;
      DataSet.SQL.Add('SELECT Name FROM PCOCategories WHERE ID = '+IntToStr(aCaption));
      DataSet.Open;
      if DataSet.RecordCount = 1 then
      begin
        Result := DataSet.Fields[0].AsString + ' Rev';
      end;
    finally
      DataSet.Free;
    end;
  end;

begin
  for I := 0 to aView.ColumnCount - 1 do
  begin
    if ContainsText(aView.Columns[I].Caption,'Caption') then
    begin
      iCaption := StrToIntDef(StringReplace(aView.Columns[I].Caption,'Caption','',[rfIgnoreCase]),0);
      if iCaption > 0 then
      begin
        aView.Columns[I].Caption := GetCaption(iCaption);
      end;
    end;
  end;
end;

end.
