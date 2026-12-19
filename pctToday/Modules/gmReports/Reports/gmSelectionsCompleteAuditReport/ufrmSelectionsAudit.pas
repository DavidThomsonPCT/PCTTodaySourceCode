unit ufrmSelectionsAudit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxMemo, cxTextEdit, cxDBEdit, cxLabel, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxGroupBox, cxRadioGroup, Vcl.ComCtrls, dxCore, cxDateUtils,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxCheckBox, System.Actions,
  Vcl.ActnList, Vcl.ToolWin, Vcl.Menus, Vcl.StdCtrls, cxButtons, System.UITypes;

type
  TfrmSelectionsAudit = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtBuilder: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    edtLotNumber: TcxDBTextEdit;
    edtPlan: TcxDBTextEdit;
    rgAuditScoreID: TcxDBRadioGroup;
    cxLabel8: TcxLabel;
    datSelectionsAudit: TFDQuery;
    dsSelectionsAudit: TDataSource;
    qryFailedReasons: TFDQuery;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ckIgnorePOAmount: TcxDBCheckBox;
    ckIgnoreSelectorAmount: TcxDBCheckBox;
    cxLabel7: TcxLabel;
    mIgnoreNotes: TcxDBMemo;
    mAuditNotes: TcxDBMemo;
    edtAuditDate: TcxDBDateEdit;
    edtAuditBy: TcxDBTextEdit;
    btnJobInputForm: TcxButton;
    ckIgnoreSelector: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure datSelectionsAuditNewRecord(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnJobInputFormClick(Sender: TObject);
  private
    FJobID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmSelectionsAudit: TfrmSelectionsAudit;

implementation

{$R *.dfm}

uses udmSelectionsCompleteAuditReport, ufrmSchedulingDEF;

procedure TfrmSelectionsAudit.acCancelExecute(Sender: TObject);
begin
  datSelectionsAudit.Cancel;
end;

procedure TfrmSelectionsAudit.acSaveExecute(Sender: TObject);
begin
  if datSelectionsAudit.State in [dsInsert, dsEdit] then datSelectionsAudit.Post;
end;

procedure TfrmSelectionsAudit.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datSelectionsAudit.Active and (datSelectionsAudit.State in [dsInsert,dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSelectionsAudit.btnJobInputFormClick(Sender: TObject);
var
  frmSchedulingDEF : TfrmSchedulingDEF;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  frmSchedulingDEF := TfrmSchedulingDEF.Create(Self);
  try
    frmSchedulingDEF.JobID := FJobID;
    frmSchedulingDEF.UserID := FUserID;
    frmSchedulingDEF.ShowDates := False;
    frmSchedulingDEF.Selection := False;
    frmSchedulingDEF.ShowModal;
  finally
    frmSchedulingDEF.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSelectionsAudit.datSelectionsAuditNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('AuditDate').AsDateTime := Now;
  DataSet.FieldByName('AuditBy').AsString := FUserID;
end;

procedure TfrmSelectionsAudit.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datSelectionsAudit.State in [dsEdit, dsinsert] then
  begin
  if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    datSelectionsAudit.Post
  else
    datSelectionsAudit.Cancel;
  end;
end;

procedure TfrmSelectionsAudit.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobinfo.Open();

  datSelectionsAudit.Close;
  datSelectionsAudit.ParamByName('JobID').AsInteger := FJobID;
  datSelectionsAudit.Open();

end;

end.
