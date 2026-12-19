unit ufrmRevisionTrackingDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, cxLabel, cxMemo, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxCalendar, cxMaskEdit, cxSpinEdit, Vcl.StdCtrls,
  cxCurrencyEdit, Vcl.Grids, Vcl.DBGrids, System.UITypes;

type
  TfrmRevisionTrackingDEF = class(TForm)
    datTracking: TADODataSet;
    dsTracking: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    qryProjectInfo: TADODataSet;
    qryCategories: TADODataSet;
    dsProjectInfo: TDataSource;
    dsCategories: TDataSource;
    qryStatus: TADODataSet;
    dsStatus: TDataSource;
    lblContractor: TcxLabel;
    edtContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtStage: TcxDBTextEdit;
    cxLabel40: TcxLabel;
    edtProjectName: TcxDBTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    Label7: TLabel;
    edtLoggedBy: TcxDBTextEdit;
    Label8: TLabel;
    Label9: TLabel;
    cbCategoryID: TcxDBLookupComboBox;
    cbRevisionStatusID: TcxDBLookupComboBox;
    mRevisionChanges: TcxDBMemo;
    mAppliedToo: TcxDBMemo;
    edtRevision: TcxDBCurrencyEdit;
    qryAlreadyExists: TADODataSet;
    btnNew: TToolButton;
    acNew: TAction;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datTrackingNewRecord(DataSet: TDataSet);
    procedure datTrackingBeforePost(DataSet: TDataSet);
    procedure datTrackingAfterOpen(DataSet: TDataSet);
    procedure acNewExecute(Sender: TObject);
  private
    FJobID: integer;
    FProductLineID: integer;
    FCategoryID: integer;
    FRevision: integer;
    FOldRevision: integer;
    FUserID: string;
    procedure GetTracking(const aJobID, aProductLineID, aCategoryID, aRevision: integer);
    function AlreadyExists(const aJobID, aProductLineID, aCategoryID, aRevision: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property CategoryID: integer read FCategoryID write FCategoryID;
    property Revision: integer read FRevision write FRevision;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmRevisionTrackingDEF: TfrmRevisionTrackingDEF;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmRevisionTrackingDEF.acCancelExecute(Sender: TObject);
begin
  datTracking.Cancel;
end;

procedure TfrmRevisionTrackingDEF.acNewExecute(Sender: TObject);
begin
  if datTracking.State in [dsInsert, dsEdit] then datTracking.Post;
  datTracking.Insert;
  cbCategoryID.SetFocus;
end;

procedure TfrmRevisionTrackingDEF.acSaveExecute(Sender: TObject);
begin
  if datTracking.State in [dsInsert, dsEdit] then datTracking.Post;
end;

procedure TfrmRevisionTrackingDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datTracking.Active and (datTracking.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmRevisionTrackingDEF.AlreadyExists(const aJobID, aProductLineID,
  aCategoryID, aRevision: integer): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.Parameters.ParamByName('JobID').Value := aJobID;
  qryAlreadyExists.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryAlreadyExists.Parameters.ParamByName('CategoryID').Value := aCategoryID;
  qryAlreadyExists.Parameters.ParamByName('Revision').Value := aRevision;
  qryAlreadyExists.Open;
  if (qryAlreadyExists.RecordCount = 1) and (qryAlreadyExists.FieldByName('RevisionCount').AsInteger = 1) then
  begin
    Result := True;
  end;
  qryAlreadyExists.Close;
end;

procedure TfrmRevisionTrackingDEF.datTrackingAfterOpen(DataSet: TDataSet);
begin
//  edtRevision.Enabled :=
  if not(DataSet.FieldByName('Revision').IsNull) then
    FOldRevision := DataSet.FieldByName('Revision').AsInteger
end;

procedure TfrmRevisionTrackingDEF.datTrackingBeforePost(DataSet: TDataSet);
begin
  if (FOldRevision <> DataSet.FieldByName('Revision').AsInteger) and
      (AlreadyExists(
        DataSet.FieldByName('JobID').AsInteger,
        DataSet.FieldByName('ProductLineID').AsInteger,
        DataSet.FieldByName('CategoryID').AsInteger,
        DataSet.FieldByName('Revision').AsInteger)) then
  begin
    MessageDlg('Revision already exists.', mtError, [mbOK], 0);
    Abort;
  end;

  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmRevisionTrackingDEF.datTrackingNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('ProductLineID').AsInteger := FProductLineID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmRevisionTrackingDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datTracking.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datTracking.Post
    else
      datTracking.Cancel;
  end;
end;

procedure TfrmRevisionTrackingDEF.FormShow(Sender: TObject);
begin
  FOldRevision := -1;
  qryCategories.Close;
  qryCategories.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
  qryCategories.Open;

  qryStatus.Close;
  qryStatus.Open;

  qryProjectInfo.Close;
  qryProjectInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryProjectInfo.Open;

  GetTracking(FJobID, FProductLineID, FCategoryID, FRevision);
end;

procedure TfrmRevisionTrackingDEF.GetTracking(const aJobID, aProductLineID,
  aCategoryID, aRevision: integer);
begin
  datTracking.Close;
  datTracking.Parameters.ParamByName('JobID').Value := aJobID;
  datTracking.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  datTracking.Parameters.ParamByName('CategoryID').Value := aCategoryID;
  datTracking.Parameters.ParamByName('Revision').Value := aRevision;
  datTracking.Open;
end;

end.
