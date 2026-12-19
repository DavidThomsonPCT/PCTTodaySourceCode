unit ufrmArchitecturalDesignerPlanDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxLabel, Data.DB, Data.Win.ADODB, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, cxHyperLinkEdit, cxDBEdit, cxDropDownEdit, cxCalendar,
  cxTextEdit, cxMaskEdit, cxMemo, Vcl.Menus, Vcl.StdCtrls, cxButtons, Vcl.Clipbrd,
  cxImage, Winapi.ShellAPI, System.IOUtils, System.UITypes, cxCurrencyEdit;

type
  TfrmArchitecturalDesignerPlanDEF = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    datPlan: TADODataSet;
    dsPlan: TDataSource;
    Panel1: TPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxDBComboBox1: TcxDBComboBox;
    edtBuilderInitials: TcxTextEdit;
    edtDocumentName: TcxDBTextEdit;
    edtDocumentDate: TcxDBDateEdit;
    hlLinkToDocument: TcxDBHyperLinkEdit;
    cxLabel6: TcxLabel;
    edtFileName: TcxDBTextEdit;
    mComments: TcxDBMemo;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    edtProjectAbbr: TcxTextEdit;
    btnCopy: TcxButton;
    imgPreview: TcxDBImage;
    btnCancelWhateverThisIs: TcxButton;
    cxLabel9: TcxLabel;
    edtDelta: TcxDBCurrencyEdit;
    qryBuilderProjectInitials: TADODataSet;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datPlanBeforePost(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure datPlanNewRecord(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnCopyClick(Sender: TObject);
    procedure imgPreviewDblClick(Sender: TObject);
    procedure datPlanAfterPost(DataSet: TDataSet);
    procedure datPlanAfterOpen(DataSet: TDataSet);
    procedure btnCancelWhateverThisIsClick(Sender: TObject);
    procedure qryBuilderProjectInitialsAfterOpen(DataSet: TDataSet);
  private
    FBuilderInitials: String;
    FJobName: String;
    FID: integer;
    FJobID: integer;
    FUserID: String;
    function MakeFileName(const aInitials, aProjectAbbr, aDocumentName: String;
      aDelta: integer; aDate: TDateTime): String;
    procedure CheckFileNameMatch();
    { Private declarations }
  protected
    procedure WMDropFiles(var Msg: TMessage); message WM_DROPFILES;
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property JobID: integer read FJobID write FJobID;
    property BuilderInitials: String read FBuilderInitials write FBuilderInitials;
    property JobName: String read FJobName write FJobName;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmArchitecturalDesignerPlanDEF: TfrmArchitecturalDesignerPlanDEF;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmLargeImagePreview;

procedure TfrmArchitecturalDesignerPlanDEF.acCancelExecute(Sender: TObject);
begin
  datPlan.Cancel;
end;

procedure TfrmArchitecturalDesignerPlanDEF.acSaveExecute(Sender: TObject);
begin
  if datPlan.State in [dsEdit, dsinsert] then datPlan.Post;
end;

procedure TfrmArchitecturalDesignerPlanDEF.ActionList1Update(
  Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datPlan.Active and (datPlan.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmArchitecturalDesignerPlanDEF.btnCancelWhateverThisIsClick(
  Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Cancel this?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datPlan.state in [dsEdit,dsInsert]) then datPlan.Edit;
    datPlan.FieldByName('CancelledBy').AsString := FUserID;
    datPlan.FieldByName('CancelledDate').AsDateTime := Now;
    datPlan.Post;
    MessageDlg('Cancelled.', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmArchitecturalDesignerPlanDEF.btnCopyClick(Sender: TObject);
begin
  Clipboard.AsText := edtFileName.Text;
end;

procedure TfrmArchitecturalDesignerPlanDEF.CheckFileNameMatch;
var
  sPath, sExtension, aRenameFile: string;
begin
  if (Length(datPlan.FieldByName('LinkToDocument').AsString) = 0) or
      (Length(datPlan.FieldByName('FileName').AsString) = 0) then exit;

  if TPath.GetFileNameWithoutExtension(datPlan.FieldByName('LinkToDocument').AsString) <> datPlan.FieldByName('FileName').AsString then
  begin
    if (MessageDlg('File Name does not match Linked Document.'+#13+#10+'Would you like to rename the Linked Document to File Name?'
      , mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      // rename File
      sPath := ExtractFilePath(datPlan.FieldByName('LinkToDocument').AsString);
      sExtension := ExtractFileExt(datPlan.FieldByName('LinkToDocument').AsString);
      aRenameFile := sPath+datPlan.FieldByName('FileName').AsString+sExtension;
      RenameFile(datPlan.FieldByName('LinkToDocument').AsString, aRenameFile);

      // update LinktoDocument
      if not(datPlan.State in [dsEdit]) then datPlan.Edit;
      datPlan.FieldByName('LinkToDocument').AsString := aRenameFile;
    end;
  end;
end;

procedure TfrmArchitecturalDesignerPlanDEF.datPlanAfterOpen(DataSet: TDataSet);
begin
  btnCopy.Enabled := Length(DataSet.FieldByName('FileName').AsString) > 0;
end;

procedure TfrmArchitecturalDesignerPlanDEF.datPlanAfterPost(DataSet: TDataSet);
begin
  FID := DataSet.FieldByName('ID').AsInteger;
  btnCopy.Enabled := Length(DataSet.FieldByName('FileName').AsString) > 0;
end;

procedure TfrmArchitecturalDesignerPlanDEF.datPlanBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('FileName').AsString :=
    MakeFileName(
      FBuilderInitials
      ,edtProjectAbbr.Text
      ,DataSet.FieldByName('DocumentName').AsString
      ,DataSet.FieldByName('Delta').AsInteger
      ,DataSet.FieldByName('DocumentDate').AsDateTime);
end;

procedure TfrmArchitecturalDesignerPlanDEF.datPlanNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmArchitecturalDesignerPlanDEF.FormCreate(Sender: TObject);
begin
  DragAcceptFiles(Handle, True);
end;

procedure TfrmArchitecturalDesignerPlanDEF.FormDestroy(Sender: TObject);
begin
  DragAcceptFiles(Handle, False);
end;

procedure TfrmArchitecturalDesignerPlanDEF.FormShow(Sender: TObject);
begin
  edtBuilderInitials.Text := FBuilderInitials;

  qryBuilderProjectInitials.Close;
  qryBuilderProjectInitials.Parameters.ParamByName('JobID').Value := FJobID;
  qryBuilderProjectInitials.Open;

  datPlan.Close;
  datPlan.Parameters.ParamByName('ID').Value := FID;
  datPlan.Open;
end;

procedure TfrmArchitecturalDesignerPlanDEF.imgPreviewDblClick(Sender: TObject);
var
  frmLargeImagePreview: TfrmLargeImagePreview;
begin
  frmLargeImagePreview := TfrmLargeImagePreview.Create(Self);
  try
    frmLargeImagePreview.ID := FID;
    frmLargeImagePreview.ShowModal;
  finally
    frmLargeImagePreview.Release;
  end;
end;

function TfrmArchitecturalDesignerPlanDEF.MakeFileName(const aInitials,
  aProjectAbbr, aDocumentName: String; aDelta: integer; aDate: TDateTime): String;
var
  sDate: String;
begin
  if aDate = 0 then
    sDate := ''
  else
    sDate :=  FormatDateTime('mm-dd-yy',aDate);

  Result := aInitials +'_'+aProjectAbbr+'_Delta '+Format('%.2d', [aDelta])+'_'+aDocumentName+' '+sDate;
end;

procedure TfrmArchitecturalDesignerPlanDEF.qryBuilderProjectInitialsAfterOpen(
  DataSet: TDataSet);
begin
  edtProjectAbbr.Text := DataSet.FieldByName('ProjectAbbr').AsString;
end;

procedure TfrmArchitecturalDesignerPlanDEF.WMDropFiles(var Msg: TMessage);
var
  hDrop: THandle;
  I, FileCount, NameLen: Integer;
  S, sFileNAme: string;
begin
  hDrop:= Msg.wParam;
  FileCount:= DragQueryFile (hDrop , $FFFFFFFF, nil, 0);

  for I:= 0 to FileCount - 1 do
  begin
    NameLen:= DragQueryFile(hDrop, I, nil, 0) + 1;
    SetLength(S, NameLen);
    DragQueryFile(hDrop, I, Pointer(S), NameLen);

    sFileName := s;

    if not(datPlan.State in [dsEdit,dsinsert]) then datPlan.Edit;
    datPlan.FieldByName('LinkToDocument').AsString := sFileName;

    CheckFileNameMatch();
  end;

  DragFinish(hDrop);
end;

end.
