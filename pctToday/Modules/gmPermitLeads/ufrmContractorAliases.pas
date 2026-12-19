unit ufrmContractorAliases;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxTextEdit, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxDBEdit, Vcl.StdCtrls, cxButtonEdit,
  Vcl.Menus, System.UITypes;

type
  TfrmContractorAliases = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    qryPCTContractor: TADODataSet;
    qryAlias: TADODataSet;
    dsPCTContractor: TDataSource;
    dsAlias: TDataSource;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    tvAlias: TcxGridDBTableView;
    lvAlias: TcxGridLevel;
    grdAlias: TcxGrid;
    tvAliasPermitPermitContractorName: TcxGridDBColumn;
    tvAliasPCTContractorName: TcxGridDBColumn;
    tvAliasContractorID: TcxGridDBColumn;
    tvAliasPermitCount: TcxGridDBColumn;
    tvAliasUnAssign: TcxGridDBColumn;
    cmdResetContractorID: TADOCommand;
    procedure tvAliasEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvAliasUnAssignPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FormShow(Sender: TObject);
    procedure tvAliasCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvAliasDblClick(Sender: TObject);
  private
    FContractorID: integer;
    FUserID: String;
    procedure SetContractorID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmContractorAliases: TfrmContractorAliases;

implementation

{$R *.dfm}

uses udmJobLeads, ufrmContractorPermits;

procedure TfrmContractorAliases.FormShow(Sender: TObject);
begin
  qryPCTContractor.Close;
  qryPCTContractor.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryPCTContractor.Open;

  qryAlias.Close;
  qryAlias.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryAlias.Open;
end;

procedure TfrmContractorAliases.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmContractorAliases.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmContractorAliases.tvAliasCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContractorAliases.tvAliasDblClick(Sender: TObject);
var
  frmContractorPermits: TfrmContractorPermits;
  iRecordID : integer;
  sName: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvAlias.Controller.SelectedRecords[0].RecordIndex;
      sName := VarToStr(tvAlias.DataController.GetValue(iRecordID, tvAliasPermitPermitContractorName.Index));
      Screen.Cursor := crSQLWait;
      frmContractorPermits := TfrmContractorPermits.Create(Self);
      try
        frmContractorPermits.UserID := FUserID;
        frmContractorPermits.ContractorName := sName;
        frmContractorPermits.ShowModal;
      finally
        frmContractorPermits.Release;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmContractorAliases.tvAliasEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if AItem = tvAliasUnAssign then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmContractorAliases.tvAliasUnAssignPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  idx: integer;
  sPermitName : String;
begin
  if (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    idx:= tvAlias.Controller.SelectedRecords[0].RecordIndex;
    sPermitName := VarToStr(tvAlias.DataController.GetValue(idx, tvAliasPermitPermitContractorName.Index));
    cmdResetContractorID.Parameters.ParamByName('ContractorName').Value := sPermitName;
    cmdResetContractorID.Execute;

    qryAlias.Close;
    qryAlias.Parameters.ParamByName('ContractorID').Value := FContractorID;
    qryAlias.Open;
  end;
end;

end.
