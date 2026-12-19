unit ufrmUploadErrorDocs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, JvExExtCtrls, JvImage, ImgList, JvImageList,
  JvExControls, JvComponent, JvImageSquare, cxControls, cxContainer,
  cxEdit, cxImage, cxShellBrowserDialog, JvDialogs, StrUtils, Buttons,
  uPCTSecureForm, Menus, JvMenus, JvComponentBase, JvSystemPopup, ComCtrls,
  JvGradient, DB, ADODB, ShellAPI, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, System.IOUtils, Vcl.AppEvnts, System.UITypes,
  dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.UI.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  FireDAC.VCLUI.Wait, FireDAC.Comp.Client, FireDAC.Comp.DataSet;

type
  TfrmUploadErrorDocs = class(TForm)
    pnlButtons: TPanel;
    lblJobNum: TLabel;
    edtJobNum: TEdit;
    btnUploadDocs: TBitBtn;
    gbErrors: TGroupBox;
    lbErrors: TListBox;
    pnlErrors: TPanel;
    gbPreview: TGroupBox;
    imgPreview: TcxImage;
    JvOpenDialog1: TJvOpenDialog;
    btnErrorsAdd: TBitBtn;
    btnErrorsRemove: TBitBtn;
    dsJob: TDataSource;
    qryJobFound: TFDQuery;
    qryJob: TFDQuery;
    updLink: TFDCommand;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnUploadDocsClick(Sender: TObject);
    procedure btnAddFilesClick(Sender: TObject);
    procedure btnRemoveFilesClick(Sender: TObject);
    procedure OnDropFiles(Sender: TObject; Point: TPoint);
    procedure ListBoxOnClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    FJobDocsServer1, FJobDocsServer2: String;
    FJobID: integer;
    FReWorkID: integer;
    FJobNum: String;
    procedure CopyToFolder(stSubFolder: String; Files: TListBox);
    function ItemExists(aListBox: TListBox; const aItem: string): Boolean;
    procedure GetJobDocsServers;
    function JobFound(const aJobNumPart: String): Boolean;
  protected
    procedure WMDropFiles(var Msg: TMessage); message WM_DROPFILES;
  public
    { Public declarations }
    property ReWorkID: integer read FReWorkID write FReWorkID;
    property JobNum: String read FJobNum write FJobNum;
  end;

var
  frmUploadErrorDocs: TfrmUploadErrorDocs;

implementation

uses uVersioning, ugasBinder, udmGasBinder, udmProductReworks;

{$R *.dfm}

procedure TfrmUploadErrorDocs.FormCreate(Sender: TObject);
begin
  DragAcceptFiles(Handle, True);
end;

procedure TfrmUploadErrorDocs.FormDestroy(Sender: TObject);
begin
  DragAcceptFiles(Handle, False);
end;

procedure TfrmUploadErrorDocs.FormShow(Sender: TObject);
begin
  GetJobDocsServers;
  if FJobNum <> '' then edtJobNum.Text := FJobNum;
  edtJobNum.SetFocus;
end;

procedure TfrmUploadErrorDocs.GetJobDocsServers;
begin
  if not(dmGasBinder.gasBinderPrefs.Active) then dmGasBinder.gasBinderPrefs.Open;
  FJobDocsServer1 := dmGasBinder.gasBinderPrefs.FieldValues['JobDocsServer1'];
  FJobDocsServer2 := dmGasBinder.gasBinderPrefs.FieldValues['JobDocsServer2'];
  dmGasBinder.gasBinderPrefs.Close;
end;

function TfrmUploadErrorDocs.ItemExists(aListBox: TListBox;
  const aItem: string): Boolean;
begin
  Result := aListBox.Items.IndexOf(aItem) >= 0;
end;

function TfrmUploadErrorDocs.JobFound(const aJobNumPart: String): Boolean;
begin
  Result := False;
  qryJobFound.Close;
  qryJobFound.ParamByName('JobNumPart').AsString := aJobNumPart;
  qryJobFound.Open();
  if qryJobFound.RecordCount <> 0 then
    Result := True;
  qryJobFound.Close;
end;

// accept dropped files
procedure TfrmUploadErrorDocs.OnDropFiles(Sender: TObject; Point: TPoint);
begin
  inherited;
end;

// add file from button
procedure TfrmUploadErrorDocs.btnAddFilesClick(Sender: TObject);
var
  i: Integer;
begin
  if JvOpenDialog1.Execute then
  begin
    for I := 0 to JvOpenDialog1.Files.Count - 1 do
    begin
      if TComponent(Sender).Name = 'btnErrorsAdd' then lbErrors.AddItem(JvOpenDialog1.Files[i], nil);
    end;    // for
    JvOpenDialog1.Files.Clear;
  end;
end;

// delete selected list box items
procedure TfrmUploadErrorDocs.btnRemoveFilesClick(Sender: TObject);
begin
  if TComponent(Sender).Name = 'btnErrorsRemove' then lbErrors.DeleteSelected;
  imgPreview.Clear;
end;

function TfrmUploadErrorDocs.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmUploadErrorDocs.WMDropFiles(var Msg: TMessage);
var
  hDrop: THandle;
  I, J, FileCount, NameLen: Integer;
  S: string;
  ctrl: TWinControl;
begin
  hDrop:= Msg.wParam;
  FileCount:= DragQueryFile (hDrop , $FFFFFFFF, nil, 0);

  for I:= 0 to FileCount - 1 do
  begin
    NameLen:= DragQueryFile(hDrop, I, nil, 0) + 1;
    SetLength(S, NameLen);
    DragQueryFile(hDrop, I, Pointer(S), NameLen);

    ctrl := FindVCLWindow(Mouse.CursorPos);

    if (ctrl is TListBox) then
      if not(ItemExists((ctrl as TListBox),s)) then (ctrl as TListBox).Items.Add(S);

    if (ctrl is TcxImage) then
    begin
      (ctrl as TcxImage).Picture.LoadFromFile(Trim(S));

      for J := 0 to ComponentCount - 1 do
      begin
        if (components[j] is TListBox) then
        begin
          if TListBox(components[j]).Parent.Visible then
            if not(ItemExists(TListBox(components[j]),s)) then TListBox(components[j]).Items.Add(S);
        end;
      end;
    end;
  end;
  DragFinish(hDrop);
end;

procedure TfrmUploadErrorDocs.btnUploadDocsClick(Sender: TObject);
var
  intJobNum, j: Integer;
  sJobFolder, stTopFolder, stSubFolder, sPart: String;
begin
  // validate the entered jobnumber, provide the folder for uploading to.
  if edtJobNum.text <> '' then
  begin
    // ignore 999 jobs
    if Pos('-', edtJobNum.Text) > 0 then
  	begin
      if StrToInt(LeftStr(edtJobNum.Text, (Pos('-', edtJobNum.Text)-1))) < 1000 then
      begin
        messageDlg('Job Number must be greater than 1000', mtError, [mbOK], 0);
        exit;
      end
    end
    else
    begin
      if StrToInt(edtJobNum.Text) < 1000 then
      begin
        messageDlg('Job Number must be greater than 1000', mtError, [mbOK], 0);
        exit;
      end;
    end;

    if not(JobFound(edtJobNum.Text)) then
    begin
        MessageDlg('Job # not found.', mtError, [mbOK], 0);
        exit;
    end;

    // any source files?
    if (lbErrors.Count = 0) then
    begin
      MessageDlg('No source files specified.', mtError, [mbOK], 0);
      exit;
    end;

    Screen.Cursor:= crHourGlass;
    // is there a part?
    if Pos('-', edtJobNum.Text) = 0 then
    begin
      intJobNum:= StrToInt(edtJobNum.Text);
      sJobFolder := edtJobNum.Text;
      //FIND JOBID
      qryJob.Close;
      qryJob.SQL.Add(
          'SELECT JD.ID '+
          'FROM PCJobData JD '+
          'WHERE JD.JobNum = '''+sJobFolder+''' AND JD.Part = '''' ');
      qryJob.Open();
      FJobID := qryJob.FieldByName('ID').AsInteger;
    end
    else
    begin
      intJobNum := StrToInt(LeftStr(edtJobNum.Text, (Pos('-', edtJobNum.Text)-1)));
      sJobFolder := Copy(edtJobNum.Text, 1, Pos('-', edtJobNum.Text)-1);
      sPart := Copy(edtJobNum.Text, Pos('-', edtJobNum.Text) +1, Length(edtJobNum.Text));
      qryJob.Close;
      qryJob.SQL.Add(
          'SELECT JD.ID '+
          'FROM PCJobData JD '+
          'WHERE JD.JobNum = '''+sJobFolder+''' AND JD.Part = '''+sPart+''' ');
      qryJob.Open();
      FJobID := qryJob.FieldByName('ID').AsInteger;

      try
        j := StrToInt(sJobFolder);
        sJobFolder := edtJobNum.Text;
      except
        sJobFolder := IntToStr(intJobNum);
      end;
    end;
    stTopFolder := FJobDocsServer1;
    stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
    stTopFolder := stTopFolder + '\' + sJobFolder;

    if not DirectoryExists(stTopFolder) then
    begin
      stTopFolder := FJobDocsServer2;
      stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);

      if not DirectoryExists(stTopFolder) then CreateDir(stTopFolder);
      stTopFolder := stTopFolder + '\' + sJobFolder;
      if not DirectoryExists(stTopFolder) then
      CreateDir(stTopFolder);
    end;

    if lbErrors.Count > 0 then
    begin

      stSubFolder := stTopFolder + '\Errors\';
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      Application.ProcessMessages;

      CopyToFolder(stSubFolder, lbErrors);
      // update the link field.
      updLink.ParamByName('ReWorkID').AsInteger := FReWorkID;
      updLink.ParamByName('Folder').AsString := stSubFolder;
      updLink.Execute();
    end;

    MessageDlg('Transfer Complete!', mtInformation, [mbOK], 0);
    lbErrors.Clear;
    imgPreview.Clear;
    imgPreview.Clear;
    edtJobNum.Clear;
    Screen.Cursor:= crDefault;
  end
  else
    MessageDlg('Please enter a Job #.', mtError, [mbOK], 0);

  Screen.Cursor:= crDefault;
  edtJobNum.SetFocus;
end;

// Perform copy
procedure TfrmUploadErrorDocs.CopyToFolder(stSubFolder: String; Files: TListBox);
var
  items: String;

  function NewFileName(const aFilename: String): String;
  var
    FileCount: Integer;
    FilePath,FilePrefix,FileSuffix: String;
    TempFileName : String;
  begin
    Result := aFileName;
    FileCount := 1;
    FilePath   := ExtractFilePath(aFilename);
    FilePrefix := TPath.GetFileNameWithoutExtension(aFilename);
    FileSuffix := ExtractFileExt(aFilename);

    repeat
      TempFileName := FilePath+FilePrefix+'('+IntToStr(FileCount)+')'+FileSuffix;
      Result := ExtractFileName(TempFileName);
      Inc(FileCount);

    until not(FileExists(TempFileName));
  end;

begin
  Application.ProcessMessages;
  for Items in Files.Items do
	begin
    if TFile.Exists(stSubFolder+'\'+ExtractFilename(Items)) then
      TFile.Copy(Items,stSubFolder+'\'+ExtractFilename(NewFileName(stSubFolder+'\'+ExtractFilename(Items))))
    else
  	  TFile.Copy(Items,stSubFolder+'\'+ExtractFilename(Items));
  end;
end;

// show picture in preview pane.
procedure TfrmUploadErrorDocs.ListBoxOnClick(Sender: TObject);
var
  sFileName, sExt: String;
begin
  sFileName := TListBox(Sender).Items[TListBox(Sender).ItemIndex];
  sExt := UpperCase(ExtractFileExt(sFileName));
  imgPreview.Picture.LoadFromFile(sFileName)
end;

end.
