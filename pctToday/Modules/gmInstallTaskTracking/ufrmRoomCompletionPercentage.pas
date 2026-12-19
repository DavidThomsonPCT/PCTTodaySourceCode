unit ufrmRoomCompletionPercentage;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel,
  cxTextEdit, cxDBEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxCalendar, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxGridBandedTableView,
  cxGridDBBandedTableView, frxClass, frxDBSet, frCoreClasses, dxUIAClasses,
  cxMemo, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, dxCore, cxDateUtils, System.UITypes;

type
  TfrmRoomCompletionPercentage = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    lblcity: TLabel;
    lblstate: TLabel;
    lblzip: TLabel;
    lblcontractor: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    edtJobLocation: TcxDBTextEdit;
    edState: TcxDBTextEdit;
    edZip: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edtStreetNum: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtSalesInitial: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    pnlPercent: TJvCaptionPanel;
    datComplete: TFDQuery;
    dsComplete: TDataSource;
    tvComplete: TcxGridDBTableView;
    lvComplete: TcxGridLevel;
    grdComplete: TcxGrid;
    tvCompleteID: TcxGridDBColumn;
    tvCompleteJobID: TcxGridDBColumn;
    tvCompleteRoomTypeID: TcxGridDBColumn;
    tvCompleteRoomNumber: TcxGridDBColumn;
    tvCompleteRoomName: TcxGridDBColumn;
    tvCompleteLoggedBy: TcxGridDBColumn;
    tvCompleteLoggedDate: TcxGridDBColumn;
    tvCompletePercentageComplete: TcxGridDBColumn;
    datCompleteID: TFDAutoIncField;
    datCompleteJobID: TIntegerField;
    datCompleteRoomTypeID: TIntegerField;
    datCompleteRoomName: TStringField;
    datCompleteLoggedBy: TStringField;
    datCompleteLoggedDate: TSQLTimeStampField;
    datCompletePercentageComplete: TIntegerField;
    datCompleteNewPercentage: TIntegerField;
    tvCompleteNewPercentage: TcxGridDBColumn;
    updChangeLog: TFDCommand;
    btvComplete: TcxGridDBBandedTableView;
    btvCompleteID: TcxGridDBBandedColumn;
    btvCompleteJobID: TcxGridDBBandedColumn;
    btvCompleteRoomTypeID: TcxGridDBBandedColumn;
    btvCompleteRoomNumber: TcxGridDBBandedColumn;
    btvCompleteRoomName: TcxGridDBBandedColumn;
    btvCompletePreviousLoggedBy: TcxGridDBBandedColumn;
    btvCompletePreviousLoggedDate: TcxGridDBBandedColumn;
    btvCompletePercentageComplete: TcxGridDBBandedColumn;
    btvCompleteNewPercentage: TcxGridDBBandedColumn;
    datCompletePreviousLoggedBy: TStringField;
    datCompletePreviousLoggedDate: TSQLTimeStampField;
    cxLabel2: TcxLabel;
    edtPart: TcxDBTextEdit;
    btnProgress: TToolButton;
    frxReport1: TfrxReport;
    dsProgressReport: TDataSource;
    frxDBDataset1: TfrxDBDataset;
    datInstallNotes: TFDQuery;
    dsInstallNotes: TDataSource;
    qryNoteCategories: TFDQuery;
    dsNoteCategories: TDataSource;
    Label2: TLabel;
    cbNoteCategoryID: TcxDBLookupComboBox;
    Label4: TLabel;
    mNotes: TcxDBMemo;
    qryAllTasks: TFDQuery;
    frxDBDataset2: TfrxDBDataset;
    Label7: TLabel;
    edtDateWorked: TcxDateEdit;
    btvCompletePart: TcxGridDBBandedColumn;
    qryProgressReport: TFDQuery;
    datCompleteRoomNumber: TFloatField;
    datCompleteNewJobID: TIntegerField;
    datCompleteCosmeticPart: TStringField;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnProgressClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datInstallNotesNewRecord(DataSet: TDataSet);
    procedure datCompleteBeforePost(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: string;
    FJobNum: integer;
    FIsAddOn: Boolean;
    procedure GetJobInfo(const aJobID: integer);
    procedure GetComplete(const aJobID: integer);
    procedure SavePercentage;
    { Private declarations }
  public
    { Public declarations }
    property JobNum: integer read FJobNum write FJobNum;
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
    property IsAddOn: Boolean read FIsAddOn write FIsAddOn;
  end;

var
  frmRoomCompletionPercentage: TfrmRoomCompletionPercentage;

implementation

{$R *.dfm}

uses udmInstallTaskTracking;

procedure TfrmRoomCompletionPercentage.acCancelExecute(Sender: TObject);
begin
  datComplete.Cancel;
  datInstallNotes.Cancel;
  datComplete.CancelUpdates;
  GetComplete(FJobID);
end;

procedure TfrmRoomCompletionPercentage.acSaveExecute(Sender: TObject);
begin
  if datComplete.State in [dsEdit, dsInsert] then datComplete.Post;
  if datInstallNotes.State in [dsEdit, dsInsert] then datInstallNotes.Post;
  SavePercentage;
end;

procedure TfrmRoomCompletionPercentage.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datComplete.Active and ((datComplete.State in [dsEdit, dsInsert]) or (datComplete.ChangeCount > 0)) or
     datInstallNotes.Active and ((datInstallNotes.State in [dsEdit, dsInsert]) or (datInstallNotes.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmRoomCompletionPercentage.btnProgressClick(Sender: TObject);
begin
  qryProgressReport.Close;
  qryProgressReport.ParamByName('JobID').AsInteger := FJobID;
  qryProgressReport.Open();

  qryAllTasks.Close;
  qryAllTasks.ParamByName('JobID').AsInteger := FJobID;
  qryAllTasks.Open();

  if frxReport1.PrepareReport then frxReport1.ShowPreparedReport;
  qryProgressReport.Close;
end;

procedure TfrmRoomCompletionPercentage.datCompleteBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('NewPercentage').AsInteger > 100 then
  begin
    MessageDlg('Cannot enter a value greater than 100.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmRoomCompletionPercentage.datInstallNotesNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmRoomCompletionPercentage.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datComplete.State in [dsEdit, dsinsert]) or (datInstallNotes.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datComplete.State in [dsEdit, dsinsert] then datComplete.Post;
      SavePercentage;
      if datInstallNotes.State in [dsEdit, dsinsert] then datInstallNotes.Post;
    end
    else
    begin
      datComplete.Cancel;
      datInstallNotes.Cancel;
    end;
  end;
end;

procedure TfrmRoomCompletionPercentage.FormShow(Sender: TObject);
begin
  GetJobInfo(FJobID);
  GetComplete(FJobID);
  edtDateWorked.Date := Now;

  qryNoteCategories.Close;
  qryNoteCategories.Open();
end;

procedure TfrmRoomCompletionPercentage.GetComplete(const aJobID: integer);
begin
  datComplete.Close;
  datComplete.ParamByName('JobID').AsInteger := aJobID;
  datComplete.Open();
end;

procedure TfrmRoomCompletionPercentage.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := aJobID;
  qryJobInfo.Open();

  datInstallNotes.Close;
  datInstallNotes.ParamByName('JobID').AsInteger := aJobID;
  datInstallNotes.Open();
end;

procedure TfrmRoomCompletionPercentage.SavePercentage;
begin
  datComplete.DisableControls;
  datComplete.First;
  while not datComplete.eof do
  begin
    if not(datComplete.FieldByName('NewPercentage').IsNull) then
    begin
      updChangeLog.ParamByName('RoomID').AsInteger := datComplete.FieldByName('ID').AsInteger;
      updChangeLog.ParamByName('Percentage').AsInteger := datComplete.FieldByName('NewPercentage').AsInteger;
      updChangeLog.ParamByName('UserID').AsString := FUserID;
      updChangeLog.ParamByName('DateWorked').AsDateTime := edtDateWorked.Date;
      updChangeLog.Execute();
    end;
    datComplete.Next;
  end;
  datComplete.First;

  GetComplete(FJobID);
  datComplete.EnableControls;
end;

end.
