unit ufrmAssignWOtoCE;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxDBEdit,
  Vcl.StdCtrls, Data.DB, Data.Win.ADODB, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.ExtCtrls, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxCurrencyEdit, cxDBLookupComboBox,
  Vcl.ComCtrls, Vcl.ToolWin, Datasnap.DBClient, Datasnap.Provider,
  System.Actions, Vcl.ActnList;

type
  TfrmAssignWOtoCE = class(TForm)
    Panel1: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    conMPCS: TADOConnection;
    qryJobInfo: TADODataSet;
    datCompanyError: TADODataSet;
    qryWorkorder: TADODataSet;
    dsJobInfo: TDataSource;
    dsCompanyError: TDataSource;
    dsWorkorder: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtContractor: TcxDBTextEdit;
    Label4: TLabel;
    edtJobName: TcxDBTextEdit;
    Label5: TLabel;
    edtJobLocation: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtOnwer: TcxDBTextEdit;
    Label6: TLabel;
    edtBuyer: TcxDBTextEdit;
    Label7: TLabel;
    tvError: TcxGridDBTableView;
    lvError: TcxGridLevel;
    grdError: TcxGrid;
    tvErrorErrorID: TcxGridDBColumn;
    tvErrorWonum: TcxGridDBColumn;
    tvErrorMainDept: TcxGridDBColumn;
    tvErrorSubDept: TcxGridDBColumn;
    tvErrorErrorComments: TcxGridDBColumn;
    tvErrorActionTaken: TcxGridDBColumn;
    tvErrorErrorCost: TcxGridDBColumn;
    tvErrorMainItem: TcxGridDBColumn;
    tvErrorMainError: TcxGridDBColumn;
    qryMainDept: TADODataSet;
    dsMainDept: TDataSource;
    qrySubDept: TADODataSet;
    dsSubDept: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    qryErrorSpecificItem: TADODataSet;
    dsErrorSpecificItem: TDataSource;
    qryErrorItems: TADODataSet;
    dsErrorItems: TDataSource;
    tvWO: TcxGridDBTableView;
    lvWO: TcxGridLevel;
    grdWO: TcxGrid;
    tvWOwoJobID: TcxGridDBColumn;
    tvWOwonum: TcxGridDBColumn;
    tvWOwodescription: TcxGridDBColumn;
    tvWOwocomments: TcxGridDBColumn;
    tvWOwoclass: TcxGridDBColumn;
    tbButtons: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    Separator2: TToolButton;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    dspCompanyError: TDataSetProvider;
    cdsCompanyError: TClientDataSet;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    procedure tvErrorEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FJobID: integer;
    FJobNum: integer;
    FPart: String;
    procedure SetJobID(const Value: integer);
    procedure OpenLookupData;
    procedure GetJobInfo(const aJobID: integer);
    procedure GetCompanyError(const aJobID: integer);
    procedure GetWorkOrder(const aJobID: integer);
    procedure SetJobNum(const Value: integer);
    procedure SetPart(const Value: String);
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property JobNum: integer read FJobNum write SetJobNum;
    property Part: String read FPart write SetPart;
  end;

var
  frmAssignWOtoCE: TfrmAssignWOtoCE;

implementation

{$R *.dfm}

uses udmErrors;

{ TfrmAssignWOtoCE }

procedure TfrmAssignWOtoCE.acCancelExecute(Sender: TObject);
begin
  if cdsCompanyError.State in [dsEdit, dsInsert] then cdsCompanyError.Post;
  if cdsCompanyError.ChangeCount > 0 then cdsCompanyError.CancelUpdates;
end;

procedure TfrmAssignWOtoCE.acSaveExecute(Sender: TObject);
begin
  if cdsCompanyError.State in [dsEdit, dsInsert] then cdsCompanyError.Post;
  if cdsCompanyError.ChangeCount > 0 then cdsCompanyError.ApplyUpdates(0);
end;

procedure TfrmAssignWOtoCE.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (cdsCompanyError.Active) and
      ((cdsCompanyError.ChangeCount > 0) or (cdsCompanyError.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAssignWOtoCE.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsCompanyError.State in [dsEdit, dsInsert] then cdsCompanyError.Post;
  if cdsCompanyError.ChangeCount > 0 then
  begin
    if (MessageDlg('Save changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsCompanyError.ApplyUpdates(0)
    else
      cdsCompanyError.CancelUpdates;
  end;
end;

procedure TfrmAssignWOtoCE.FormShow(Sender: TObject);
begin
  tvError.DataController.Filter.BeginUpdate;
  try
    tvError.DataController.Filter.Root.Clear;
    tvError.DataController.Filter.Root.AddItem(tvErrorWONum, foEqual, Null,'Blanks');
  finally
    tvError.DataController.Filter.Active := True;
    tvError.DataController.Filter.EndUpdate;
  end;

  GetJobInfo(FJobID);
  GetCompanyError(FJobID);
  GetWorkOrder(FJobID);
end;

procedure TfrmAssignWOtoCE.GetCompanyError(const aJobID: integer);
begin
  cdsCompanyError.Close;
  datCompanyError.Parameters.ParamByName('JobID').Value := AJobID;
  cdsCompanyError.Open;
end;

procedure TfrmAssignWOtoCE.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := AJobID;
  qryJobInfo.Open;
end;

procedure TfrmAssignWOtoCE.GetWorkOrder(const aJobID: integer);
begin
  qryWorkOrder.Close;
  qryWorkOrder.Parameters.ParamByName('JobID').Value := AJobID;
  qryWorkOrder.Open;
end;

procedure TfrmAssignWOtoCE.OpenLookupData;
begin
  qryMainDept.Close;
  qryMainDept.Open;

  qrySubDept.Close;
  qrySubDept.Open;

  qryErrorSpecificItem.Close;
  qryErrorSpecificItem.Open;

  qryErrorItems.Close;
  qryErrorItems.Open;
end;

procedure TfrmAssignWOtoCE.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmAssignWOtoCE.SetJobNum(const Value: integer);
begin
  FJobNum := Value;
end;

procedure TfrmAssignWOtoCE.SetPart(const Value: String);
begin
  FPart := Value;
end;

procedure TfrmAssignWOtoCE.tvErrorEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvErrorWonum then AAllow := True;
end;

end.
