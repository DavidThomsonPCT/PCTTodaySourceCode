unit ufrmContractAmendmentDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList, Data.DB,
  Data.Win.ADODB, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.StdCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, System.UITypes, dxUIAClasses;

type
  TfrmContractAmendmentDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsContracts: TDataSource;
    dsProjectInfo: TDataSource;
    qryProjectInfo: TADODataSet;
    datContracts: TADODataSet;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlProject: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    edtStatusLoggedDate: TcxDBDateEdit;
    edtStatusLoggedBy: TcxDBTextEdit;
    edtProjectType: TcxDBTextEdit;
    edtStatus: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    edtBuilderName: TcxDBTextEdit;
    pnlContract: TJvCaptionPanel;
    grdContracts: TcxGrid;
    tvContracts: TcxGridDBTableView;
    tvContractsID: TcxGridDBColumn;
    tvContractsProjectID: TcxGridDBColumn;
    tvContractsCode: TcxGridDBColumn;
    tvContractsComments: TcxGridDBColumn;
    tvContractsLoggedBy: TcxGridDBColumn;
    tvContractsLoggedDate: TcxGridDBColumn;
    lvContracts: TcxGridLevel;
    procedure datContractsNewRecord(DataSet: TDataSet);
    procedure tvContractsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvContractsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvContractsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvContractsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvContractsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FProjectID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmContractAmendmentDEF: TfrmContractAmendmentDEF;

implementation

{$R *.dfm}

uses udmProdSchedule, uGridOperations;

procedure TfrmContractAmendmentDEF.acCancelExecute(Sender: TObject);
begin
  datContracts.Cancel;
end;

procedure TfrmContractAmendmentDEF.acSaveExecute(Sender: TObject);
begin
  if datContracts.State in [dsEdit, dsInsert] then datContracts.Post;
end;

procedure TfrmContractAmendmentDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datContracts.Active and (datContracts.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmContractAmendmentDEF.datContractsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmContractAmendmentDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datContracts.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datContracts.Post;
    end;
  end;
end;

procedure TfrmContractAmendmentDEF.FormShow(Sender: TObject);
begin
  qryProjectInfo.Close;
  qryProjectInfo.Parameters.ParamByName('ProjectID').Value := FProjectID;
  qryProjectInfo.Open;

  datContracts.Close;
  datContracts.Parameters.ParamByName('ProjectID').Value := FProjectID;
  datContracts.Open;
end;

procedure TfrmContractAmendmentDEF.tvContractsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and (ARecord.RecordIndex <> -1) then AAllow := False;
end;

procedure TfrmContractAmendmentDEF.tvContractsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then abort;
end;

procedure TfrmContractAmendmentDEF.tvContractsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmContractAmendmentDEF.tvContractsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if ((tvContracts.Controller.FocusedRowIndex = -1) and
    ((AItem = tvContractsCode) or (AItem = tvContractsComments))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmContractAmendmentDEF.tvContractsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_DOWN) or (Key = VK_UP) then abort;
end;

end.
