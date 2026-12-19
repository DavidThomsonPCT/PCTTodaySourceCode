unit ufrmDelphProjectTemplate;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, cxTextEdit, cxMemo,
  cxPC, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxDBEdit, IOUtils, IniFiles,
  Vcl.Menus, System.UITypes, ShellAPI, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.Grids, Vcl.DBGrids, cxCustomListBox,
  cxListBox, cxImageComboBox, dxUIAClasses, System.StrUtils;

type
  TufrmDelphiProjectTemplate = class(TForm)
    qryTemplate: TFDQuery;
    dsTemplate: TDataSource;
    Panel1: TPanel;
    Label1: TLabel;
    edtProjectName: TEdit;
    btnCreateProject: TButton;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    SetProjectPath1: TMenuItem;
    qryProjectType: TFDQuery;
    dsProjectType: TDataSource;
    cbProjectType: TcxImageComboBox;
    Label2: TLabel;
    N1: TMenuItem;
    N2: TMenuItem;
    procedure btnCreateProjectClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    function ReadIniFile : boolean;
    procedure SaveIniFile;
    procedure SetProjectPath1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
  private
    { Private declarations }
    ProjectFolder: String;
    function ValidateProjectName(const aProjectName: string): Boolean;
  public
    { Public declarations }
  end;

var
  ufrmDelphiProjectTemplate: TufrmDelphiProjectTemplate;

implementation

{$R *.dfm}

uses ufrmSetProjectPath, udmTemplate, ufrmCode;

procedure TufrmDelphiProjectTemplate.btnCreateProjectClick(Sender: TObject);
var
  I: Integer;
  FileNames, NewFileName: String;
  NewProjectPath, DPRName: string;
  Contents: TStringList;
begin
  if Length(ProjectFolder) = 0 then
  begin
    MessageDlg('Please Set Project Folder', mtConfirmation, [mbOK], 0);
    SetProjectPath1Click(Self);
  end;

  if ContainsText(cbProjectType.Text,'Report') then  ProjectFolder := ProjectFolder+'\gmReports\Reports';

  if not(ValidateProjectName(edtProjectName.Text)) then
  begin
    edtProjectName.SetFocus;
    exit;
  end;

  Contents := TStringList.Create;
  NewProjectPath :=
    IncludeTrailingPathDelimiter(ProjectFolder)+ IncludeTrailingPathDelimiter(edtProjectName.Text);

  if not(TDirectory.Exists(NewProjectPath)) then
    ForceDirectories(NewProjectPath)
  else
  begin
    if (MessageDlg('Folder already exists.'+#13+#10+'Overwrite?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
    Exit;
  end;

  FileNames := StringReplace(edtProjectName.Text,'gm','',[]);

  qryTemplate.Close;
  qryTemplate.ParamByName('ID').AsInteger := cbProjectType.Properties.Items[cbProjectType.ItemIndex].Value;
  qryTemplate.Open();

  while not qryTemplate.eof do
  begin
    Contents.Clear;
    Contents.Add(qryTemplate.FieldByName('FileContents').AsString);

    for I := 0 to Contents.Count - 1 do
    begin
      Contents.Strings[i] := StringReplace(Contents.Strings[i],'Template',FileNames,[rfReplaceAll]);
    end;

    NewFileName :=
      StringReplace(qryTemplate.FieldByName('Filename').AsString,'Template',FileNames,[rfReplaceAll]);

    NewFileName := StringReplace(NewFileName,'ReportReport','Report',[]);
    Contents.SaveToFile(NewProjectPath+NewFileName);

    qryTemplate.Next;
  end;
  qryTemplate.Close;
  Contents.Free;
  MessageDlg('Project Created.', mtInformation, [mbOK], 0);

  if (MessageDlg('Open in Delphi?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    DPRName :=
      IncludeTrailingPathDelimiter(ProjectFolder)+
        IncludeTrailingPathDelimiter(edtProjectName.Text)+
          edtProjectName.Text+'.dpr';
    if FileExists(DPRName) then
      ShellExecute(Handle,'open', PChar(DPRName), nil, nil, SW_SHOWNORMAL);
  end;
end;

procedure TufrmDelphiProjectTemplate.FormShow(Sender: TObject);
begin
  if not(ReadIniFile) then
  begin
    MessageDlg('Please Set Project Folder', mtConfirmation, [mbOK], 0);
    SetProjectPath1Click(nil);
  end;

  qryProjectType.Close;
  qryProjectType.Open();
  cbProjectType.Properties.Items.Clear;
  while not qryProjectType.eof do
  begin
    with cbProjectType.Properties.Items.Add do
    begin
      Value := qryProjectType.FieldByName('ID').AsString;
        Description := qryProjectType.FieldByName('Description').AsString;
    end;
    qryProjectType.Next;
  end;
  qryProjectType.Close;
end;

procedure TufrmDelphiProjectTemplate.N2Click(Sender: TObject);
var
  frmCode :TfrmCode;
begin
  Screen.Cursor := crSQLWait;
  frmCode := TfrmCode.Create(Self);
  try
    frmCode.ShowModal;
  finally
    frmCode.Release;
    qryTemplate.Close;
    qryTemplate.Open();
    Screen.Cursor := crDefault;
  end;
end;

function TufrmDelphiProjectTemplate.ReadIniFile: boolean;
var
  ReportsIni: TIniFile;     // Ini Files with Drive Names & Email Server
  Inifilename: string;
  slIni: TStringList;
begin
  result  := false;
  Inifilename := ChangeFileExt(Application.EXEName,'.ini');
  if not FileExists(Inifilename) then
  begin
    slIni := TStringList.Create;
    try
      slIni.Append('[ProjectFolder]');
      slIni.Append('Path = ');
      slIni.SaveToFile(Inifilename);
    finally
      slIni.Free;
    end;
  end
  else
  begin
    ReportsIni  := TiniFile.Create(IniFileName);
    try
      ProjectFolder := ReportsIni.ReadString('ProjectFolder','Path','Error');
      result      := true;
    finally
      ReportsIni.Free;
    end;
  end;
end;

procedure TufrmDelphiProjectTemplate.SaveIniFile;
var
  ini : TIniFile;
begin
  ini := TIniFile.Create(ChangeFileExt(Application.ExeName,'.ini'));
  ini.WriteString('ProjectFolder','Path',ProjectFolder);
  ini.Free;
end;

procedure TufrmDelphiProjectTemplate.SetProjectPath1Click(Sender: TObject);
var
  frmSetProjectPath: TfrmSetProjectPath;
begin

  frmSetProjectPath := TfrmSetProjectPath.Create(Self);
  try
    frmSetProjectPath.ProjectFolder := ProjectFolder;
    frmSetProjectPath.ShowModal;
  finally
    ProjectFolder := frmSetProjectPath.ProjectFolder;
    frmSetProjectPath.Release;
    SaveIniFile;
  end;
end;

function TufrmDelphiProjectTemplate.ValidateProjectName(
  const aProjectName: string): Boolean;
begin
  Result := False;
  if Copy(aProjectName,1,2) <> 'gm' then
  begin
    MessageDlg('Project names must begin with ''gm''.', mtError, [mbOK], 0);
  end
  else
    Result := True;
end;

end.
