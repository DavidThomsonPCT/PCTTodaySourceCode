unit ufrmTagURITDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxRichEdit, cxDBRichEdit,
  cxHyperLinkEdit, dxUIAClasses;

type
  TfrmTagURITDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsTagURIT: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlTagURIT: TJvCaptionPanel;
    datTagURIT: TFDQuery;
    qryChange: TFDQuery;
    qryStatus: TFDQuery;
    dsChange: TDataSource;
    dsStatus: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cbIT: TcxDBLookupComboBox;
    cbStatusID: TcxDBLookupComboBox;
    cbChangeID: TcxDBLookupComboBox;
    qryUsers: TFDQuery;
    dsUsers: TDataSource;
    qryOwner: TFDQuery;
    reNotes: TcxDBRichEdit;
    Label6: TLabel;
    cbPriorityID: TcxDBLookupComboBox;
    qryPriority: TFDQuery;
    dsPriority: TDataSource;
    Label7: TLabel;
    edtDocumentLink: TcxDBHyperLinkEdit;
    qryAppName: TFDQuery;
    dsAppName: TDataSource;
    cbAppID: TcxDBLookupComboBox;
    insAppName: TFDCommand;
    Label8: TLabel;
    cbDepartment: TcxDBLookupComboBox;
    cmdAddDepartment: TFDCommand;
    qryDepartment: TFDQuery;
    dsDepartment: TDataSource;
    Label9: TLabel;
    mAppLines: TcxMemo;
    updAppChanges: TFDCommand;
    qryAppChanges: TFDQuery;
    dsAppChanges: TDataSource;
    delAppChanges: TFDCommand;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datTagURITBeforePost(DataSet: TDataSet);
    procedure cbStatusIDPropertiesCloseUp(Sender: TObject);
    procedure reNotesDblClick(Sender: TObject);
    procedure cbAppIDPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure cbDepartmentPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure datTagURITAfterPost(DataSet: TDataSet);
    procedure mAppLinesPropertiesChange(Sender: TObject);
    procedure cbStatusIDPropertiesInitPopup(Sender: TObject);
  private
    FID: integer;
    FUserID: String;
    FLinesChanged : boolean;
    function GetStatusOwner(const aStatus: String): String;
    procedure AddAppName(const aAppName: String);
    procedure AddDepartment(const aDepartment: String);
    procedure SaveAppLines(const aTagMainID: integer; aChanges: TcxMemo);
    procedure LoadAppLines(const atagMainID: integer; aChanges: TcxMemo);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmTagURITDEF: TfrmTagURITDEF;

implementation

uses udmTagURIT, ufrmRichTextEdit;

{$R *.dfm}

procedure TfrmTagURITDEF.acCancelExecute(Sender: TObject);
begin
  datTagURIT.Cancel;
  mAppLines.Lines.Clear;
end;

procedure TfrmTagURITDEF.acNewExecute(Sender: TObject);
begin
  if datTagURIT.State in [dsEdit, dsInsert] then datTagURIT.Post;
  datTagURIT.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmTagURITDEF.acSaveExecute(Sender: TObject);
begin
  if datTagURIT.State in [dsEdit, dsInsert] then datTagURIT.Post;
end;

procedure TfrmTagURITDEF.AddAppName(const aAppName: String);
begin
  insAppName.ParamByName('AppName').AsString := aAppName;
  insAppName.Execute();
  qryAppName.Close;
  qryAppName.Open();
end;

procedure TfrmTagURITDEF.AddDepartment(const aDepartment: String);
begin
  cmdAddDepartment.ParamByName('Department').AsString := aDepartment;
  cmdAddDepartment.Execute();
  qryDepartment.Close;
  qryDepartment.Open();
end;

procedure TfrmTagURITDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datTagURIT.Active and ((datTagURIT.State in [dsEdit, dsInsert]) or FLinesChanged);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmTagURITDEF.cbAppIDPropertiesNewLookupDisplayText(Sender: TObject;
  const AText: TCaption);
begin
  AddAppName(AText);
end;

procedure TfrmTagURITDEF.cbDepartmentPropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  AddDepartment(AText);
end;

procedure TfrmTagURITDEF.cbStatusIDPropertiesCloseUp(Sender: TObject);
begin
  qryStatus.Filtered := False;
  if (ContainsText(FUserID,'DavidT')) or (ContainsText(FUserID,'JakeS')) then
  begin
    if not(datTagURIT.State in [dsEdit, dsinsert]) then datTagURIT.Edit;
    datTagURIT.FieldByName('IT').AsString := GetStatusOwner(cbStatusID.Text);
  end;
end;

procedure TfrmTagURITDEF.cbStatusIDPropertiesInitPopup(Sender: TObject);
begin
  qryStatus.Filtered := True;
end;

procedure TfrmTagURITDEF.datTagURITAfterPost(DataSet: TDataSet);
begin
  SaveAppLines(DataSet.FieldByName('ID').AsInteger, mAppLines);
  LoadAppLines(DataSet.FieldByName('ID').AsInteger, mAppLines);
end;

procedure TfrmTagURITDEF.datTagURITBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('TagIn').AsDateTime := Now;
end;

procedure TfrmTagURITDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datTagURIT.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datTagURIT.Post
    else
      datTagURIT.Cancel;
  end;
end;

procedure TfrmTagURITDEF.FormShow(Sender: TObject);
begin
  FLinesChanged := False;

  qryAppName.Close;
  qryAppName.Open();

  qryChange.Close;
  qryChange.Open();

  qryStatus.Close;
  qryStatus.Open();

  qryPriority.Close;
  qryPriority.Open();

  qryUsers.Close;
  qryUsers.Open();

  qryDepartment.Close;
  qryDepartment.Open();

  datTagURIT.Close;
  datTagURIT.ParamByName('ID').AsInteger := FID;
  datTagURIT.Open;
end;

function TfrmTagURITDEF.GetStatusOwner(const aStatus: String): String;
begin
  Result := '';
  qryOwner.Close;
  qryOwner.ParamByName('Status').AsString := aStatus;
  qryOwner.Open();
  if qryOwner.RecordCount = 1 then
  begin
    if Length(qryOwner.FieldByName('Owner').AsString) > 0 then
    begin
      Result := qryOwner.FieldByName('Owner').AsString;
    end;
  end;
  qryOwner.Close;
end;

procedure TfrmTagURITDEF.LoadAppLines(const atagMainID: integer;
  aChanges: TcxMemo);
begin
  qryAppChanges.Close;
  qryAppChanges.ParamByName('tagMainID').AsInteger := atagMainID;
  qryAppChanges.Open();

  aChanges.Lines.Clear;
  while not qryAppChanges.eof do
  begin
    aChanges.Lines.Append
      (qryAppChanges.FieldByName('Changes').AsString);
    qryAppChanges.Next;
  end;
  qryAppChanges.Close;
  FLinesChanged := False;
end;

procedure TfrmTagURITDEF.mAppLinesPropertiesChange(Sender: TObject);
begin
  FLinesChanged := True;
end;

procedure TfrmTagURITDEF.reNotesDblClick(Sender: TObject);
var
  MS: TMemoryStream;
  frmRichTextEdit: TfrmRichTextEdit;
begin
  MS := TMemoryStream.Create;
  try
    reNotes.Lines.SaveToStream(MS);
    frmRichTextEdit := TfrmRichTextEdit.Create(nil);
    try
      frmRichTextEdit.DocumentStream := MS;
      frmRichTextEdit.ShowModal;

      if frmRichTextEdit.Modified then
      begin
        if not (datTagURIT.State in [dsInsert, dsEdit]) then
          datTagURIT.Edit;
        MS.Position := 0;
        reNotes.Lines.LoadFromStream(MS);
        datTagURIT.Post;
      end;
    finally
      frmRichTextEdit.Free;
    end;
  finally
    MS.Free;
  end;
end;

procedure TfrmTagURITDEF.SaveAppLines(const aTagMainID: integer;
  aChanges: TcxMemo);
var
  sLines: String;
  iLineID: integer;
begin
  if aChanges.Lines.Count = 0 then exit;

  delAppChanges.ParamByName('tagMainID').AsInteger := aTagMainID;
  delAppChanges.Execute();

  for var I := 0 to aChanges.Lines.Count - 1 do
  begin
    iLineID := I + 1;
    sLines := aChanges.Lines[I];
    updAppChanges.ParamByName('tagMainID').AsInteger := aTagMainID;
    updAppChanges.ParamByName('LineID').AsInteger := iLineID;
    updAppChanges.ParamByName('Line').AsString := sLines;
    updAppChanges.Execute();
  end;
end;

end.



