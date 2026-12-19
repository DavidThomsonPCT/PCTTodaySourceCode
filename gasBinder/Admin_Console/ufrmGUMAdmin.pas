unit ufrmGUMAdmin;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, Menus, JvMenus, JvComponent, JvSystemPopup,
  ComCtrls, JvExControls, JvGradient, cxTextEdit, cxLabel, Buttons,
  StdCtrls, cxButtons, cxMaskEdit, cxDropDownEdit, cxControls, cxContainer,
  cxEdit, cxGroupBox, ExtCtrls, JvExComCtrls, JvComCtrls, JvCheckTreeView, JvBaseDlg,
  JvSelectDirectory, JvBrowseFolder, JvSearchFiles, JvComponentBase,
  cxCheckBox, cxGraphics, cxLookAndFeelPainters, dxSkinsCore, ADODB,
  pctuserclass, ugasbinder, ufrmAbout, ShlObj, IOUtils, Types,
  cxShellCommon, Mask, JvExMask, JvToolEdit, cxShellListView, cxShellComboBox,
  IniFiles, ActiveX, cxLookAndFeels, cxListView, Data.DB, System.UITypes,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  cxDBData, cxCalendar, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxClasses, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxPC, dxScrollbarAnnotations, dxmdaset, DateUtils,
  cxCurrencyEdit, dxBarBuiltInMenu, dxUIAClasses, System.StrUtils;

type
  TcxDragNodeControlObject = class(TcxDragControlObject);

  TfrmGUMAdmin = class(TForm)
    gbDestination: TGroupBox;
    cbDestination: TcxComboBox;
    popFileList: TJvPopupMenu;
    mitmClear: TMenuItem;
    mitmDeleteSelected: TMenuItem;
    dlgDestinationBrentwoodFolder: TJvBrowseForFolderDialog;
    btnDeployNewVersion: TcxButton;
    FileSearch: TJvSearchFiles;
    cbxDeployToStaging: TcxCheckBox;
    N1: TMenuItem;
    Drop1: TMenuItem;
    spSendSQLEmail: TADOStoredProc;
    cxPageControl1: TcxPageControl;
    tsPromote: TcxTabSheet;
    tsOutOfDate: TcxTabSheet;
    pnlSelectFile: TPanel;
    GroupBox1: TGroupBox;
    Panel1: TPanel;
    JvDirectoryEdit1: TJvDirectoryEdit;
    pnlDragDrop: TPanel;
    gbFileList: TGroupBox;
    lbFileList: TListBox;
    mDPR: TFDMemTable;
    mDPRDPRPathName: TStringField;
    mDPRPASPathName: TStringField;
    mDPRModifiedDate: TDateTimeField;
    mDPRDPRName: TStringField;
    mDPRPASName: TStringField;
    mDPRSQLModDate: TDateTimeField;
    dsDPR: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    styOld: TcxStyle;
    styNew: TcxStyle;
    adoGetModifiedDate: TADODataSet;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    tvDPRPathName: TcxGridDBColumn;
    tvPASPathName: TcxGridDBColumn;
    tvDPRName: TcxGridDBColumn;
    tvPASName: TcxGridDBColumn;
    tvModifiedDate: TcxGridDBColumn;
    tvSQLModDate: TcxGridDBColumn;
    lv: TcxGridLevel;
    sytHeader: TcxStyle;
    styOdd: TcxStyle;
    Panel2: TPanel;
    cbIgnoreOutOfDate: TCheckBox;
    btnUpdateLastModified: TButton;
    mDPROutOfDate: TBooleanField;
    tvOutOfDate: TcxGridDBColumn;
    mDPRDelphiXE: TBooleanField;
    tvDelphiXE: TcxGridDBColumn;
    gbPreviousVersions: TGroupBox;
    cbPreviousVersions: TcxComboBox;
    btnRevert: TcxButton;
    cbApplications: TcxComboBox;
    lblSelectApplication: TcxLabel;
    lblSelectVersion: TcxLabel;
    dlgDestinationPleasantonFolder: TJvBrowseForFolderDialog;
    cbDeployToPleasanton: TCheckBox;
    mFiles: TdxMemData;
    tsCopyTime: TcxTabSheet;
    dsFiles: TDataSource;
    grdTime: TcxGrid;
    tvTime: TcxGridDBTableView;
    lvTime: TcxGridLevel;
    mFilesFileName: TStringField;
    mFilesStartTime: TDateTimeField;
    mFilesEndTime: TDateTimeField;
    mFilesFileSize: TIntegerField;
    tvTimeRecId: TcxGridDBColumn;
    tvTimeFileName: TcxGridDBColumn;
    tvTimeFileSize: TcxGridDBColumn;
    tvTimeStartTime: TcxGridDBColumn;
    tvTimeEndTime: TcxGridDBColumn;
    mFilesSecondsTaken: TStringField;
    mFilesMinutesTaken: TStringField;
    tvTimeSecondsTaken: TcxGridDBColumn;
    tvTimeMinutesTaken: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure mitmClearClick(Sender: TObject);
    procedure mitmDeleteSelectedClick(Sender: TObject);
    procedure cbApplicationsClick(Sender: TObject);
    procedure cbPreviousVersionsClick(Sender: TObject);
    procedure btnRevertClick(Sender: TObject);
    procedure btnDeployNewVersionClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Drop1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure slvSourceFilesCurrentFolderChanged(
      Sender: TcxCustomShellListView);
    procedure slvSourceFilesAddFolder(Sender: TObject; AFolder: TcxShellFolder;
      var ACanAdd: Boolean);
    procedure lbFileListDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure slvSourceFilesEditing(Sender: TObject; Item: TListItem;
      var AllowEdit: Boolean);
    procedure slvSourceFilesMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure slvSourceFilesMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure lbFileListDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure btnUpdateLastModifiedClick(Sender: TObject);
    procedure JvDirectoryEdit1AfterDialog(Sender: TObject; var AName: string;
      var AAction: Boolean);
    procedure tvModifiedDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure mFilesCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    bJustCopyFiles, DelphiXE: Boolean;
    UserPath, SourcePath: String;
    ClickPoint: TPoint;
    ShellListView: TcxShellListView;
    OutOfDateCount: integer;
    function GetCurrentVersion(sAppName: string): string;
    function GetAppPath(sAppName, sAppVer: string): string; overload;
    function GetAppPath(sAppName: string): string; overload;
    function HasDevelopmentReferences(const aDPRPath: String;
      var aFileNames: TStringList): boolean;
    function HasOutOfDateFiles(const aDPRPath: String): boolean;
    procedure ArchiveApplication(sAppName, sAppVer: string);
    function RenameFiles(sOriginalFile, sNewPattern: string): string;
    procedure MoveFiles(slFiles: TStrings; sDestination: string);
    function MoveOldFiles(slFiles: TStrings; sDestination, sPattern: string):
      Boolean;
    procedure CopyFiles(slFiles: TStrings; sDestination: string);
    procedure MoveToArchive(slFiles: TStrings; sDestination: string);
    function FindFilesLike(sFilePattern, sPath: string): TStrings;
    function ReadIniFile : boolean;
    procedure SaveIniFile;
    procedure SendSQLEmail(sRecipients : String; slBody, slAttachments: TStringList;
      sSubject: String);
    procedure SetShellListViewColumnWidth();
    procedure FindFiles(FilesList: TStringList; StartDir, FileMask: string);
    function GetFileDate(TheFileName: string): String;
    procedure GetPASInfo(const aDPR: String);
    procedure UpdateLastModifed;
    function FileSize(const aFilename: String): Int64;
  public
    { Public declarations }
    DragNode: TTreeNode;
  end;

var
  frmGUMAdmin: TfrmGUMAdmin;
  ARCHIVE_PATH: String; //('\\pctshare\pcti$\Applications\Archive\');

Const
  BRENTWOOD_SERVER = 'pct-fs1';
  PLEASANTON_SERVER = 'Perseus.pds.local';
  DEST_PATH = '\\$AppServer$\pcti$\Applications\';

implementation

uses
  udmGasbinder, uVersioning;

{$R *.dfm}

procedure TfrmGUMAdmin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  SaveIniFile;
  ShellListView.Free;
//  inherited;
end;

procedure TfrmGUMAdmin.FormCreate(Sender: TObject);
begin

  if pctUser.SecLvl <> 111 then
  begin
    MessageDlg('This program may only be run by a member of the IT department.'
      + #10#13 + 'Please see IT for help.', mtError, [mbOK], 0);

    GASBinder.SecurityShutdown;
  end;
  UserPath :=
    '\\PCT-FS1\Users Documents$\'+GetEnvironmentVariable('username')+'\My Documents\PCT Projects';

  ARCHIVE_PATH :=
    '\\' + gasBinder.sAppServerName+'\pcti$\Applications\Archive\';

  with cbDestination.Properties do
  begin
    Items.Clear;
    Items.Add(DEST_PATH);
    Items.Add(DEST_PATH + 'pctToday\');
    Items.Add(DEST_PATH + 'pctToday\Modules\');
    Items.Add(DEST_PATH + 'pctTest\');
    Items.Add(DEST_PATH + 'pctTest\Modules\');
  end;

  cbDestination.ItemIndex := 2;

  // populate the revert applications combobox
  with dmGASBinder.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT DISTINCT AppID FROM gasGUM');
    Open;
    while not Eof do
    begin
      cbApplications.Properties.Items.Add(FieldByName('AppID').AsString);
      Next;
    end; // while
    Close;
  end; // with

  ShellListView := TcxShellListView.Create(Self);
  with ShellListView do
  begin
    Parent := GroupBox1;
    Top := 45;
    Width := 524;
    Height := 320;
    Align := alClient;
    DragDropSettings.AllowDragObjects := False;
    DragDropSettings.DefaultDropEffect := deCopy;
    MultiSelect := True;
    Options.AutoExecute := False;
    Root.BrowseFolder := bfCustomPath;
    Root.CustomPath := 'C:\Users\sqldev03\Documents\PCT Projects';
    TabOrder := 0;
    ViewStyle := vsReport;
    OnAddFolder := slvSourceFilesAddFolder;
    OnCurrentFolderChanged := slvSourceFilesCurrentFolderChanged;
    OnEditing := slvSourceFilesEditing;
    OnMouseDown := slvSourceFilesMouseDown;
    OnMouseMove := slvSourceFilesMouseMove;
  end;

//  Applog.Msg := 'EXIT frmGUMAdmin.FormCreate';
end;

procedure TfrmGUMAdmin.FormShow(Sender: TObject);
begin
//  inherited;
  // retrieve combobox start folder from dialog box default.

  if ReadIniFile then
  begin
    if DirectoryExists(SourcePath) then
    begin
      JvDirectoryEdit1.InitialDir := SourcePath;
      JvDirectoryEdit1.Text := SourcePath;
      ShellListView.Root.CustomPath := SourcePath;
      HasOutOfDateFiles(SourcePath+'\');
    end
    else
    begin
      JvDirectoryEdit1.InitialDir := TPath.GetDocumentsPath;
      JvDirectoryEdit1.Text := TPath.GetDocumentsPath;
      ShellListView.Root.BrowseFolder := bfDesktop;
      HasOutOfDateFiles(TPath.GetDocumentsPath+'\');
    end;
  end
  else
  begin
    if DirectoryExists(UserPath) then
    begin
      JvDirectoryEdit1.InitialDir := UserPath;
      ShellListView.Root.CustomPath := UserPath;
    end
    else
    begin
      ShellListView.Root.BrowseFolder := bfDesktop;
    end;
  end;
  SetShellListViewColumnWidth;
end;

procedure TfrmGUMAdmin.SaveIniFile;
var
  ini : TIniFile;
begin
  ini := TIniFile.Create(ChangeFileExt(Application.ExeName,'.ini'));
  ini.WriteString('SourcePath','Path',ShellListView.AbsolutePath);
  ini.Free;
end;

procedure TfrmGUMAdmin.SendSQLEmail(sRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmGUMAdmin.SetShellListViewColumnWidth;
begin
  ShellListView.InnerListView.Column[0].Width := 180;
  ShellListView.InnerListView.Column[1].Width := 75;
  ShellListView.InnerListView.Column[2].Width := 125;
  ShellListView.InnerListView.Column[3].Width := 125;
end;

procedure TfrmGUMAdmin.slvSourceFilesAddFolder(Sender: TObject;
  AFolder: TcxShellFolder; var ACanAdd: Boolean);

  function IsExtSupported(const aFileName: String): Boolean;
  var
    AExt: String;
  begin
    AExt := UpperCase(ExtractFileExt(AFileName));
    Result := (AExt = '.TXT') or (AExt = '.EXE') or (AExt = '.INI');
  end;

begin
//  inherited;
  ACanAdd := AFolder.IsFolder or IsExtSupported(AFolder.PathName);
end;

procedure TfrmGUMAdmin.slvSourceFilesCurrentFolderChanged(
  Sender: TcxCustomShellListView);
begin
//  inherited;
  SetShellListViewColumnWidth;
end;

procedure TfrmGUMAdmin.slvSourceFilesEditing(Sender: TObject; Item: TListItem;
  var AllowEdit: Boolean);
begin
//  inherited;
  AllowEdit := False;
end;

procedure TfrmGUMAdmin.slvSourceFilesMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
//  inherited;
  ClickPoint := Point(X, Y);
end;

procedure TfrmGUMAdmin.slvSourceFilesMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
//  inherited;
  if TcxShellListView(Sender).Dragging then
    Exit;

  if (ssLeft in Shift) and ((Abs(ClickPoint.X - X) > Mouse.DragThreshold) or (Abs(ClickPoint.Y - Y) > Mouse.DragThreshold)) then
    TcxShellListView(Sender).BeginDrag(True);
end;

procedure TfrmGUMAdmin.tvModifiedDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ThisMod, ThatMod: String;
begin
//  inherited;
  if not(VarIsNull(ARecord.Values[AItem.Index])) then
  begin
    ThisMod := ARecord.Values[AItem.Index];
    ThatMod := VarToStr(ARecord.Values[tv.GetColumnByFieldName('SQLModDate').Index]);

    if (ThisMod < ThatMod) then aStyle := styOld;
    if (ThisMod > ThatMod) then aStyle := styNew;
  end;
end;

procedure TfrmGUMAdmin.UpdateLastModifed;
begin
  if not(mDPR.Active) then mDPR.Open;
  mDPR.DisableControls;
  mDPR.First;
  while not mDPR.eof do
  begin
    adoGetModifiedDate.Close;
    adoGetModifiedDate.Parameters.ParamByName('PASName').Value := mDPR.FieldByName('PASName').AsString;
    adoGetModifiedDate.Parameters.ParamByName('DelphiXE').Value := mDPR.FieldByName('DelphiXE').AsBoolean;
    adoGetModifiedDate.Open;
    if adoGetModifiedDate.RecordCount = 1 then
    begin
      adoGetModifiedDate.Edit;
      adoGetModifiedDate.FieldByName('DelphiXE').AsBoolean:= DelphiXE;
      adoGetModifiedDate.FieldByName('LastModifiedDate').AsDateTime := mDPR.FieldByName('ModifiedDate').AsDateTime;
      adoGetModifiedDate.Post;
    end
    else
    begin
      adoGetModifiedDate.Insert;
      adoGetModifiedDate.FieldByName('PASName').AsString := mDPR.FieldByName('PAsName').AsString;
      adoGetModifiedDate.FieldByName('DelphiXE').AsBoolean:= DelphiXE;
      if mDPR.FieldByName('ModifiedDate').AsString = '' then
        adoGetModifiedDate.FieldByName('LastModifiedDate').Clear
      else
        adoGetModifiedDate.FieldByName('LastModifiedDate').AsDateTime := mDPR.FieldByName('ModifiedDate').AsDateTime;

      adoGetModifiedDate.Post;
    end;
    mDPR.Next;
  end;
  mDPR.First;
  mDPR.EnableControls;
  HasOutOfDateFiles(JvDirectoryEdit1.Directory);
end;

procedure TfrmGUMAdmin.mFilesCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('SecondsTaken').AsString :=
    FloatToStr(SecondsBetween(DataSet.FieldByName('StartTime').AsDateTime, DataSet.FieldByName('EndTime').AsDateTime));

  DataSet.FieldByName('MinutesTaken').AsString :=
    FloatToStr(MinutesBetween(DataSet.FieldByName('StartTime').AsDateTime, DataSet.FieldByName('EndTime').AsDateTime));
end;

procedure TfrmGUMAdmin.mitmClearClick(Sender: TObject);
begin
//  inherited;
//  Applog.Msg := '  ENTER mitmClearClick';
  lbFileList.Clear;
  btnDeployNewVersion.Enabled := False;
//  Applog.Msg := '  EXIT mitmClearClick';
end;

procedure TfrmGUMAdmin.mitmDeleteSelectedClick(Sender: TObject);
begin
//  inherited;
//  Applog.Msg := 'ENTER mitmDeleteSelectedClick';
  with lbFileList do
  begin
    DeleteSelected;
    if items.Count = 0 then
      btnDeployNewVersion.Enabled := False;
  end; // with
//  Applog.Msg := 'EXIT mitmDeleteSelectedClick';
end;

procedure TfrmGUMAdmin.cbApplicationsClick(Sender: TObject);
begin
//  inherited;
//  Applog.Msg := 'ENTER cbApplicationsClick';
  cbPreviousVersions.Clear;
  cbPreviousVersions.Properties.Items.Clear;
  btnRevert.Enabled := False;
  with dmGASBinder.qrySearch do
  begin
    Close;
    SQL.Clear;
//    SQL.Add(
//      'SELECT AppVer FROM gasGUM WHERE AppID = ''' + cbApplications.Text + ''' AND Date_Offline IS NOT NULL');
    SQL.Add(
      'SELECT AppVer FROM gasGUM WHERE AppID = ''' + cbApplications.Text + ''' AND Date_Offline IS NOT NULL');
    Open;
    while not Eof do
    begin
      cbPreviousVersions.Properties.Items.Add(FieldByName('AppVer').AsString);
      Next;
    end; // while
    Close;
  end; // with
//  Applog.Msg := 'EXIT cbApplicationsClick';
end;

procedure TfrmGUMAdmin.cbPreviousVersionsClick(Sender: TObject);
begin
  if TcxComboBox(Sender).Text <> '' then
  begin
    btnDeployNewVersion.Enabled := False;
    btnRevert.Enabled := True;
  end
  else
  begin
    btnRevert.Enabled := False;
    btnDeployNewVersion.Enabled := True;
  end;
end;

procedure TfrmGUMAdmin.btnRevertClick(Sender: TObject);
var
  sAppName, sAppVer, sOldAppVer, sPath, sStatement: string;
  slFileNames: TStringList;
  DBCommand: TADOCommand;
begin
//  inherited;
  //1: determine currently deployed version
  //2: archive current version and associated files (ApplicationName.*) -  append exe version to file names
  //3: change path field and date_offline field in gasGUM of current version
  //4: get path of new version from gasGUM
  //5: move new version and associated files to selected destination folder
  //6: change path for new version to selected destination folder in gasGUM and change date_offline to null
  try
  //  Applog.Msg := 'ENTER btnRevertClick';
    slFileNames := TStringList.Create;
    //slNewFileNames:= TStringList.Create;
    DBCommand := TADOCommand.Create(Application);
    DBCommand.Connection := dmGASBinder.dbGASBinder;
    if cbDestination.Text = '' then
    begin
      MessageDlg('Please select a destination path', mtError, [mbOK], 0);
    //  Applog.Msg := '  No destination path selected, exiting.';
      cbDestination.SetFocus;
      exit;
    end;

    sAppName := cbApplications.Text;
    sAppVer := cbPreviousVersions.Text;
  //  Applog.Msg := '  Reverting Application: ' + cbApplications.Text + ' / Version: ' + sAppVer;
    with dmGASBinder.qrySearch3 do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM gasGUM where AppID = ''' + sAppName +
        ''' AND AppVer = ''' +
        sAppVer + '''');
      Open;
      if not Eof then
      begin
        //archive current App -*************************ADD A CHECK TO SEE IF NEW VERSION IS COPIED OVER, OTHERWISE UNDO ARCHIVE*********************
        sOldAppVer := GetCurrentVersion(sAppName);
        ArchiveApplication(sAppName, sOldAppVer);
        //rename version to be deployed from 'name - x.x.x.x' to 'name'
        //find files like version to be deployed and rename them too
        sAppVer := FieldByName('AppVer').AsString;
        sPath := ExtractFilePath(FieldByName('UpdatePath').AsString);
        slFileNames.AddStrings(FindFilesLike(ChangeFileExt(sAppName, '') + ' - '
          + sAppVer + '.exe', sPath));
        {for I := 0 to slFileNames.Count - 1 do begin    // Iterate
          slNewFileNames.Add(RenameFile(slFileNames[I], ChangeFileExt(sAppName, '')));
        end;    // for }
        if slFileNames.Count > 0 then
        begin
          //move files
          //MoveFiles(slNewFileNames, cbDestination.Text);
          if not MoveOldFiles(slFileNames, cbDestination.Text,
            ChangeFileExt(sAppName, '')) then
          begin
          //  Applog.Msg := '  Revert failed.';
            Close;
            Exit;
          end;

          // update the gasGum table with the reverted info.
          sStatement := ('UPDATE gasGUM SET UpdatePath = ''' + cbDestination.Text
            + '\' + sAppName +
            ''', LastChangeBy = ''' + GASBinder.UserID + ''', Date_OffLine = ' +
            'NULL, LastChangeDt = ''' + DateTimeToStr(Now) +
            ''' WHERE AppID = ''' + sAppName +
            ''' AND AppVer = ''' + sAppVer + '''');
          DBCommand.CommandText := sStatement;
          DBCommand.Execute;
        //  Applog.Msg := '    Updated gasGUM Table.';

          // set old apps active flag to true
          sStatement := ('UPDATE GasApps SET Active = ''True'' WHERE AppID = '''
            +
            sAppName + ''' AND CurrentVersion = ''' + sAppVer + '''');
          DBCommand.CommandText := sStatement;
          DBCommand.Execute;
        //  Applog.Msg := '    Updated gasApps Table.';

          // delete new app from all deployed tables (so the verion # can be used again)
          // delete from gasapps
        //  Applog.Msg := '    Delete all instances of the new app we are reverting from.';
          sStatement := ('DELETE from GasApps WHERE AppID = ''' +
            sAppName + ''' AND CurrentVersion = ''' + sOldAppVer + '''');
          DBCommand.CommandText := sStatement;
          DBCommand.Execute;
        //  Applog.Msg := '      Deleted new app from gasApp tables.';

          // delete from gasForms
          sStatement := ('DELETE from gasForms WHERE AppID = ''' + sAppName + '-'
            + sAppVer + '''');
          DBCommand.CommandText := sStatement;
          DBCommand.Execute;
        //  Applog.Msg := '      Deleted from gasForms.';

          // delete from gasBinderMap
          sStatement := ('DELETE from gasBinderMap WHERE AppID = ''' + sAppName +
            '-' + sAppVer + '''');
          DBCommand.CommandText := sStatement;
          DBCommand.Execute;
        //  Applog.Msg := '    Deleted from gasBinderMap.';

          // delete from gasComponentLists
          sStatement := ('DELETE from gasComponentLists WHERE AppID = ''' +
            sAppName + '-' + sAppVer + '''');
          DBCommand.CommandText := sStatement;
          DBCommand.Execute;
        //  Applog.Msg := '    Deleted from gasComponentLists.';

          MessageDlg('Successfully reverted to ' + sAppName + ' - ' + sAppVer,
            mtInformation, [mbOK], 0);
        //  Applog.Msg := '  REVERT SUCCESFUL.';
        end
        else
        begin
          MessageDlg('Could not find archived files', mtError, [mbOK], 0);
        //  Applog.Msg := '  REVERT FAILED.';
        end;
        Close;
      end;
    end; // with
  finally
    // free resources
    FreeAndNil(slFileNames);
    //FreeAndNil(slNewFileNames);
    FreeAndNil(DBCommand);
  //  Applog.Msg := 'EXIT btnRevertClick';
    cbPreviousVersions.Text := '';
    cbApplications.Text := '';
  end; // try/finally
end;

procedure TfrmGUMAdmin.btnUpdateLastModifiedClick(Sender: TObject);
begin
//  inherited;
  UpdateLastModifed;
end;

function TfrmGUMAdmin.GetAppPath(sAppName: string): string;
begin
//  Applog.Msg := '  ENTER GetAppPath(' + sAppName + ')';
  Result := '';
  with dmGASBinder.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add(
      'SELECT TOP 1 UpdatePath FROM gasGUM WHERE AppID = ''' + sAppName +''' ORDER BY AppVer DESC ');
    Open;
    if not Eof then
    begin
      Result := ExtractFilePath(FieldByName('UpdatePath').AsString);
    //  Applog.Msg := '    Path = ' + Result;
    end
    else
    //  Applog.Msg := '    No path found.';
    Close;
  end; // with
//  Applog.Msg := '  EXIT GetAppPath(' + sAppName + ')';
end;

function TfrmGUMAdmin.GetCurrentVersion(sAppName: string): string;
begin
//  inherited;
//  Applog.Msg := '  ENTER GetCurrentVersion(' + sAppName + ')';
  Result := '';
  with dmGASBinder.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT AppVer FROM gasGUM WHERE AppID = ''' + sAppName +
      ''' AND Date_Offline IS NULL ORDER BY Date_Online DESC');
    Open;
    if not Eof then
    begin
      Result := FieldByName('AppVer').AsString;
    //  Applog.Msg := '    Version ' + Result + ' found.';
    end
    else
    //  Applog.Msg := '    No current version found.';
    Close;
  end; // with
//  Applog.Msg := '  EXIT GetCurrentVersion(' + sAppName + ')';
end;

function TfrmGUMAdmin.GetFileDate(TheFileName: string): String;
var
  FHandle: integer;
  fFileName: String;
begin
  Result := '';
  FFileName :=  JvDirectoryEdit1.Directory +'\'+TheFileName;
  if FileExists(FFileName) then
  begin
    FHandle := FileOpen(FFileName, 0);
    try
      Result := DateTimeToStr(FileDateToDateTime(FileGetDate(FHandle)));
    finally
      FileClose(FHandle);
    end;
  end;
end;

procedure TfrmGUMAdmin.GetPASInfo(const aDPR: String);
var
  I, J: Integer;
  slPAS : TStringList;
  Start, Stop: boolean;
  First, Last: Integer;
  ModDate: String;
begin
  Start := False;
  Stop  := False;

  slPAS := TStringList.Create;
  try

    slPAS.LoadFromFile(aDPR);
    for J := 0 to slPAS.Count - 1 do
    begin
      if Pos('USES',UpperCase(Trim(slPAS.Strings[J]))) > 0 then Start := True;
      if (Start) and (Length(Trim(slPAS.Strings[J])) = 0) then Stop  := True;
      if Stop then break;
      if (Start) then
      begin
        if (Pos(' IN ',UpperCase(Trim(slPAS.Strings[J]))) > 0) then
//          (Pos('\',UpperCase(Trim(slPAS.Strings[J]))) > 0) then
        begin
          First := Pos(' in ',slPAS.Strings[J])+5;
          Last := (Pos('.pas',slPAS.Strings[J])+4) - First;
          modDate := GetFileDate(Copy(slPAS.Strings[J],First,Last));
          mDPR.Insert;
          mDPR.FieldByName('DPRPathName').AsString := aDPR;
          mDPR.FieldByName('PASPathName').AsString := Copy(slPAS.Strings[J],First,Last);
          mDPR.FieldByName('DPRName').AsString := ExtractFileName(aDPR);
          mDPR.FieldByName('PASName').AsString := ExtractFileName(Copy(slPAS.Strings[J],First,Last));
          mDPR.FieldByName('DelphiXE').AsBoolean := DelphiXE;
          if ModDate = '' then
            mDPR.FieldByName('ModifiedDate').Clear
          else
            mDPR.FieldByName('ModifiedDate').AsString := ModDate;

          mDPR.FieldByName('OutOfDate').AsBoolean := False;
          mDPR.Post;
        end;
      end;
    end;
  finally
    slPAS.Free;
  end;
end;

function TfrmGUMAdmin.HasDevelopmentReferences(const aDPRPath: String;
  var aFileNames: TStringList): boolean;
var
  I,J: Integer;
  Start, Stop: Boolean;
  sFileName, sPathFileName: string;
  slDPRLIst, slPASFiles, slSourceCode: TStringList;

  function GetDPR(const aFilePath: String): TStringList;
  var
    sr: TSearchRec;
    FileAttrs: Integer;
  begin
    Result := TStringList.Create;
    Result.Clear;
    FileAttrs := faAnyFile;
    if (FindFirst(aFilePath + '*.dpr', FileAttrs, sr) = 0) then
    begin
      Result.Append(aFilePath+sr.Name);
      FindClose(sr);
    end;
  end;

  function FindTest(const aFilePathName: String;
    var aFileName: string): boolean;
  var
    slCode: TStringList;
  begin
    Result := False;

    slCode := TStringList.Create;
    if FileExists(aFilePathName) then
    begin
      slCode.LoadFromFile(aFilePathName);
      if ContainsText(slCode.Text,'APOLLO') or ContainsText(slCode.Text,'SQLTest') then
      begin
        Result := True;
        aFileName := aFilePathName;
      end;
    end;

    if FileExists(ChangeFileExt(aFilePathName,'.dfm')) then
    begin
      slCode.LoadFromFile(ChangeFileExt(aFilePathName,'.dfm'));
      if ContainsText(slCode.Text,'APOLLO')  or ContainsText(slCode.Text,'SQLTest') then
      begin
        Result := True;
        aFileName := ChangeFileExt(aFilePathName,'.dfm');
      end;
    end;
    slCode.Free;
  end;

begin
  Result := False;
  slPASFiles := TStringList.Create;
  slDPRList := TStringList.Create;
  slSourceCode := TStringList.Create;

  slPASFiles.Clear;
  slDPRList.Clear;
  slSourceCode.Clear;

  slDPRList := GetDPR(aDPRPath);

  for I := 0 to slDPRList.Count - 1 do
  begin
    if (FindTest(ChangeFileExt(slDPRList.Strings[i],'.dproj'),sFileName)) then aFileNames.Append(sFileName);

    Start := False;
    Stop  := False;
    slPASFiles.LoadFromFile(slDPRList.Strings[i]);
    for J := 0 to slPASFiles.Count - 1 do
    begin
      if Pos('USES',UpperCase(Trim(slPASFiles.Strings[J]))) > 0 then Start := True;
      if (Start) and (Length(Trim(slPASFiles.Strings[J])) = 0) then Stop  := True;
      if Stop then break;
      if (Start) then
      begin
        if (Pos(' IN ',UpperCase(Trim(slPASFiles.Strings[J]))) > 0) then
        begin
          sPathFilename := Copy(slPASFiles.Strings[J],Pos(' IN ',UpperCase(Trim(slPASFiles.Strings[J])))+7,Length(slPASFiles.Strings[J]) - Pos('''',Trim(slPASFiles.Strings[J])));
          sPathFilename := Copy(sPathFilename,1,Pos('''',sPathFilename)-1);
          slSourceCode.Append(sPathFilename);
        end;
      end;
    end;
  end;

  for I := 0 to slSourceCode.Count - 1 do
  begin
    if FindTest(aDPRPath+slSourceCode.Strings[i],sFileName) then aFileNames.Append(sFileName);
  end;

  Result := aFileNames.Count > 0;

  slPASFiles.Free;
  slSourceCode.Free;
  slDPRList.Free;
end;

function TfrmGUMAdmin.HasOutOfDateFiles(const aDPRPath: String): boolean;
var
  I: Integer;
  slDPR : TStringList;
begin
  Result := False;
  OutOfDateCount := 0;
  DelphiXE := Pos('ADOXE',aDPRPath) > 0;

  mDPR.Close;

  if cbIgnoreOutOfDate.Checked then exit;

  mDPR.Open;

  Screen.Cursor := crHourGlass;
  slDPR := TStringList.Create;
  try
    FindFiles(slDPR, aDPRPath, '*.dpr');
    for I := slDPR.Count - 1 downto 0 do
    begin
      if (Pos('DPROJ',UpperCase(slDPR.Strings[I])) > 0)
        or (Pos('DEPRECATED',UpperCase(slDPR.Strings[I])) > 0)
          or (Pos('.OLD',UpperCase(slDPR.Strings[I])) > 0) then
        slDPR.Delete(I);
    end;

    mDPR.DisableControls;
    for I := slDPR.Count - 1 downto 0 do
    begin
      GetPASInfo(slDPR.Strings[i]);
    end;
  finally
    mDPR.First;
    while not mDPR.eof do
    begin
      adoGetModifiedDate.Close;
      adoGetModifiedDate.Parameters.ParamByName('PASName').Value := mDPR.FieldByName('PASName').AsString;
      adoGetModifiedDate.Parameters.ParamByName('DelphiXE').Value := DelphiXE;
      adoGetModifiedDate.Open;
      if adoGetModifiedDate.RecordCount = 1 then
      begin
        mDPR.Edit;
        if adoGetModifiedDate.FieldByName('LastModifiedDate').AsString = '' then
          mDPR.FieldByName('SQLModDate').Clear
        else
          mDPR.FieldByName('SQLModDate').AsDateTime := adoGetModifiedDate.FieldByName('LastModifiedDate').AsDateTime;
        mDPR.Post;
      end;

      if mDPR.FieldByName('ModifiedDate').AsDateTime < mDPR.FieldByName('SQLModDate').AsDateTime then
      begin
        mDPR.Edit;
        mDPR.FieldByName('OutOfDate').AsBoolean := True;
        mDPR.Post;
        Inc(OutOfDateCount);
      end;

      mDPR.Next;
    end;

    if OutofDateCount <> 0 then Result := True;

    mDPR.First;
    mDPR.EnableControls;
    slDPR.Free;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmGUMAdmin.JvDirectoryEdit1AfterDialog(Sender: TObject;
  var AName: string; var AAction: Boolean);
begin
//  inherited;
  HasOutOfDateFiles(AName+'\');
  ShellListView.Root.CustomPath := AName;
end;

procedure TfrmGUMAdmin.lbFileListDragDrop(Sender, Source: TObject; X,
  Y: Integer);
begin
//  inherited;
  if Source is TcxDragControlObject then
    Drop1.OnClick(Source);
//    TListBox(Sender).Items.Add(TcxDragNodeControlObject(Source).DragNode.Text);
end;

procedure TfrmGUMAdmin.lbFileListDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
//  inherited;
  Accept := Source is TcxDragControlObject;
end;

function TfrmGUMAdmin.GetAppPath(sAppName, sAppVer: string): string;
begin
//  inherited;
//  Applog.Msg := '  ENTER GetAppPath(' + sAppName + ', ' + sAppVer + ')';
  Result := '';
  with dmGASBinder.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add(
      'SELECT UpdatePath FROM gasGUM WHERE AppID = ''' + sAppName +''' AND AppVer = ''' + sAppVer + '''');
    Open;
    if not Eof then
    begin
      Result := ExtractFilePath(FieldByName('UpdatePath').AsString);
    //  Applog.Msg := '    Path = ' + Result;
    end
    else
    //  Applog.Msg := '    No path found.';
    Close;
  end; // with
//  Applog.Msg := '  EXIT GetAppPath(' + sAppName + ', ' + sAppVer + ')';
end;

procedure TfrmGUMAdmin.btnDeployNewVersionClick(Sender: TObject);
var
  i: Integer;
  sAppName, sAppVer, sAppDest: string;
  sRecipients : String;
  slBody, slAttachments: TStringList;
  slAssociatedFiles, slExeNames, slExeVers: TStringList;
  sPath: String;
  slAPOLLOList: TStringList;
begin
//  inherited;
  //1: archive current version and associated files (ApplicationName.*) -  append exe version to file names
  //2: change path field and date_offline field in gasGUM of current version
  //3: move new version and associated files to selected destination folder
  //4: check database server leto/apollo

  mFiles.Close;
  mFiles.Open;

  slAPOLLOList := TStringList.Create;
  btnDeployNewVersion.Enabled := True;
  try
    sPath := ShellListView.AbsolutePath+'\';
    if HasDevelopmentReferences(sPath, slAPOLLOList) then
    begin
      MessageDlg('APOLLO found in '+slAPOLLOList.CommaText, mtError, [mbOK], 0);
      btnDeployNewVersion.Enabled := False;
    end
    else
    if HasOutOfDateFiles(JvDirectoryEdit1.Directory) then
    begin
      MessageDlg('Out Of Date pas files', mtError, [mbOK], 0);
      cxPageControl1.ActivePage := tsOutOfDate;
      btnDeployNewVersion.Enabled := False;
    end
    else
    begin
    //  Applog.Msg := 'ENTER btnDeployNewVersionClick';
      slExeNames := TStringList.Create;
      slExeVers := TStringList.Create;
      slAssociatedFiles := TStringList.Create;
      if cbDestination.Text = '' then
      begin
        MessageDlg('Please select a destination path', mtError, [mbOK], 0);
        cbDestination.SetFocus;
        exit;
      end;

      if cbxDeployToStaging.State = cbsChecked then
      begin
      //  Applog.Msg := '    Just copying files';
        bJustCopyFiles := True;
      end
      else
        bJustCopyFiles := False;

    // if deploy to staging area...
      if not bJustCopyFiles then
      begin
        with lbFileList do
        begin
          //check for old version...
          for I := 0 to Items.Count - 1 do
          begin
            if Pos('.EXE', UpperCase(Items[I])) > 0 then
            begin
              sAppName := ExtractFileName(Items[I]);
              sAppVer := ExtractEXEVersion(Items[I]);
              if GetAppPath(sAppName, sAppVer) <> '' then
              begin
                MessageDlg('This version of ' + sAppName +
                  ' has already been deployed.', mtError, [mbOK], 0);
                Items.Clear;
                exit;
              end;
              slExeNames.Add(sAppName);
              slExeVers.Add(sAppVer);
              //            sAppVer := GetCurrentVersion(sAppName);
            end;
          end;
        end; // with lbFileList do
      end; // if DeployToStaging.state

      // if not deploying to staging area, archive old apps.
      if (Pos('Testing', StringReplace(IncludeTrailingPathDelimiter(cbDestination.Text),'$AppServer$',BRENTWOOD_SERVER,[])) > 0) and (cbxDeployToStaging.State <>
        cbsChecked) then
      begin
        MessageDlg('You''ve specified deploying to the staging area, however' + #13
          + #10 +
          '           the path is set for production area.', mtError, [mbOK], 0);
        exit;
      end;

//      if cbxDeployToStaging.State = cbsUnChecked then ArchiveApplication(sAppName, sAppVer);  dzt
      ArchiveApplication(sAppName, sAppVer);

      //all old exe versions have been archived, move our file list now.
      if lbFileList.Items.Count > 0 then
      begin
      //  Applog.Msg := '  Moving files...';
        CopyFiles(
          lbFileList.Items,
          StringReplace(IncludeTrailingPathDelimiter(cbDestination.Text),
          '$AppServer$',
          BRENTWOOD_SERVER,[]));

        if cbDeployToPleasanton.Checked then
          CopyFiles(
              lbFileList.Items,
              StringReplace(IncludeTrailingPathDelimiter(cbDestination.Text),
              '$AppServer$',
              PLEASANTON_SERVER,[]));
      end
      else
      begin
      //  Applog.msg := 'No files to transfer, exiting.';
        exit;
      end;
      sAppDest := '';
      if not bJustCopyFiles then
      begin
        sAppDest := 'PRODUCTION';
        //loop through list of exe's and insert info into gasGUM table.
        if cbxDeployToStaging.State = cbsUnChecked then
        begin
        //  Applog.Msg := '  Updating gasGUM table...';
          for I := 0 to slExeNames.Count - 1 do
          begin // Iterate
            with dmGASBinder.tblGasGUM do
            begin
              if not Active then Open;

              Insert;
              FieldValues['AppID'] := slExeNames[I];
              FieldValues['AppVer'] := slExeVers[I];
              FieldValues['Date_Online'] := Now;
              FieldValues['LastChangeDt'] := Now;
              FieldValues['LastChangeBy'] := GASBinder.UserID;
              FieldValues['UpdatePath'] :=
                StringReplace(IncludeTrailingPathDelimiter(cbDestination.Text),'$AppServer$',BRENTWOOD_SERVER,[]) +
              slExeNames[I];
              Post;
          end; // with
        end; // for
      end; // if
    end;

    // flip the gasApps Active flag for the new application
    with dmGASBinder.qryGasApps do
    begin
      // turn the currently active applications Active flag to false
      sql.clear;
      sql.Add('Select * from gasApps where AppID = ''' + sAppName +
        ''' AND Active = 1');
      Open;
      if RecordCount > 0 then
      begin
        Edit;
        dmGasBinder.qryGasApps.FieldValues['Active'] := 0; // not active anymore
        Post;
      //  Applog.Msg := '  Turned old app Active=false';
        // set the new application active flag to true
        sql.Clear;
        sql.Add('Select * from gasApps where AppID = ''' + sAppName +
          ''' AND CurrentVersion = ''' + sAppVer + '''');
        Open;
        Edit;
        dmGasBinder.qryGasApps.FieldValues['Active'] := 1; // new app is active
        Post;
      //  Applog.Msg := '  Turned the new app Active= true';
        Close;
      end;
    end;

    // send email notification
    sRecipients := '';

    if not(dmGAsBinder.gasBinderPrefs.Active) then dmGAsBinder.gasBinderPrefs.Open;

    sRecipients := dmGAsBinder.gasBinderPrefs.FieldByName('QAEmailAddr').AsString;
    slBody := TStringList.Create;
    slAttachments := TStringList.Create;

    if sAppDest = '' then sAppDest := 'TESTING';

    if sAppName = '' then sAppName := lbFileList.Items[0];

    if bJustCopyFiles then
      slBody.Add(sAppName+' was just deployed to the TESTING AREA for smoke test.')
    else
      slBody.Add(sAppName + ' was just deployed to PRODUCTION.');

    SendSQLEmail(sRecipients, slBody, slAttachments, ExtractFileName(sAppName)+' was just deployed to ' + sAppDest);
    MessageDlg(sAppName + ' application successfully deployed.', mtInformation,[mbOK], 0);
    lbFileList.Items.Clear;
    end;

    UpdateLastModifed;
  finally
    // free resources
    FreeAndNil(slExeNames);
    FreeAndNil(slAssociatedFiles);
    FreeAndNil(slExeVers);
    FreeAndNil(slBody);
    FreeAndNil(slAttachments);
    FreeAndNil(slAPOLLOList);

    lbFileList.Clear; // clear deploy list
    cbDestination.ItemIndex := -1; // reset destination folder
    cbxDeployToStaging.State := cbsUnChecked;
  //  Applog.Msg := 'EXIT btnDeployNewVersionClick';
  end; // try/finally
end;

procedure TfrmGUMAdmin.ArchiveApplication(sAppName, sAppVer: string);
var
  I: Integer;
  sRootName,
  sTempName,
  sPath: string;
  slNewNames: TStringList;
  //  Cursor: Pointer;
begin
  //find, rename, and move files to \\pctshare\pcti$\Applications\Archive.
  try
  //  Applog.Msg := '  ENTER ArchiveApplication(' + sAppName + ', ' + sAppVer + ')';
    slNewNames := TStringList.Create;
    sPath := GetAppPath(sAppName);
//    if sPath = '' then //don't have a previous entry, nothing to archive...
//      exit;

    sRootName := ChangeFileExt(sAppName, '') + ' - ' + sAppVer;
    with FileSearch do
    begin
      FileParams.FileMasks.Clear;
      FileParams.FileMasks.Add(ChangeFileExt(sAppName, '.*'));
      RootDirectory := sPath;
      Search;
      for I := 0 to Files.Count - 1 do
      begin // Iterate
      //  Applog.Msg := '    Found ' + Files[I];
        Application.ProcessMessages;
      end; // for

//      if Files.Count > 0 then Applog.Msg := '    Now renaming files.';
//
      for I := 0 to Files.Count - 1 do
      begin // Iterate
//        //rename each file...
//        //MessageDlg(Files[I], mtInformation, [mbOK], 0);    //Debug
        sTempName := RenameFiles(Files[I], sRootName);
//        //AppLog.Msg:= '    Changed ' + Files[I] + ' to ' + sTempName;    //logged in RenameFile()
        slNewNames.Add(sTempName);
        Application.ProcessMessages;
      end; // for
    end; // with

    if slNewNames.Count = 0 then
    begin //no files to move, we're done.
    //  Applog.Msg := '    No files found.';
      exit;
    end;
  //  Applog.Msg := '    Now moving files.';
    MoveToArchive(slNewNames, ARCHIVE_PATH);
    dmGASBinder.dbGASBinder.Execute('UPDATE gasGUM SET UpdatePath = ''' +
      ARCHIVE_PATH + sRootName + '.exe'',' +
      ' LastChangeBy = ''' + GASBinder.UserID + ''', Date_OffLine = ''' +
      DateTimeToStr(Now) + ''', LastChangeDt = ''' + DateTimeToStr(Now) +
      ''' WHERE AppID = ''' + sAppName +
      ''' AND AppVer = ''' + sAppVer + '''');

  finally
    // free resources
    FreeAndNil(slNewNames);
  //  Applog.Msg := '  EXIT ArchiveApplication(' + sAppName + ', ' + sAppVer + ')';
  end; // try/finally
end;

function TfrmGUMAdmin.ReadIniFile: boolean;
var
  ReportsIni: TIniFile;     // Ini Files with Drive Names & Email Server
  Inifilename: string;
begin
  result  := false;
  Inifilename := ChangeFileExt(Application.EXEName,'.ini');
  if not FileExists(Inifilename) then
    MessageDlg('Cannot find Ini file in ' + IniFileName, mtError, [mbOK], 0)
  else
    try
      ReportsIni := TiniFile.Create(IniFileName);
      SourcePath := ReportsIni.ReadString('SourcePath','Path','Error');
      result     := true;
    finally
      ReportsIni.Free;
    end;
end;

function TfrmGUMAdmin.RenameFiles(sOriginalFile, sNewPattern: string): string;
var
  sPath,
  sFileExt,
  sNewName: string;
begin
//  Applog.Msg := '    ENTER RenameFile(' + sOriginalFile + ', ' + sNewPattern +')';
  sPath := ExtractFilePath(sOriginalFile);
  sFileExt := ExtractFileExt(sOriginalFile);
  sNewName := sPath + sNewPattern + sFileExt;

//  RenameFile(sOriginalFile, sNewPattern);
  RenameFile(sOriginalFile, sNewName);

  Result := sNewName;

//  Applog.Msg := '      New name = ' + Result;
////  Applog.Msg := '    EXIT RenameFile(' + sOriginalFile + ', ' + sNewPattern +')';
//  Applog.Msg := '    EXIT RenameFile(' + sOriginalFile + ', ' + sNewName +')';
end;

procedure TfrmGUMAdmin.MoveFiles(slFiles: TStrings; sDestination: string);
var
  Items: String;
  I: Integer;
begin
//  Applog.Msg := '  ENTER MoveFiles('+slFiles.CommaText+', '+sDestination+')';

  for I := 0 to slFiles.Count - 1 do
	begin
    Items := slFiles.Strings[I];
	  TFile.Copy(Items,sDestination+'\'+ExtractFilename(Items));
  end;
//  Applog.Msg := '  EXIT MoveFiles('+slFiles.CommaText+', '+sDestination+')';
end;

function TfrmGUMAdmin.MoveOldFiles(slFiles: TStrings; sDestination,
  sPattern: string): Boolean;
var
  I: Integer;
begin
  //move old (archived) files back to production.
  //must change file name from something like 'gmLeads - 1.0.0.1.exe' to 'gmLeads.exe'
//  Applog.Msg := '  ENTER MoveOldFiles';
  Result := True; //default success.
  if sDestination[Length(sDestination)] <> '\' then
    sDestination := sDestination + '\';

  for I := 0 to slFiles.Count - 1 do
  begin
    TFile.Move((slFiles[I]), (sDestination + sPattern + ExtractFileExt(slFiles[I])));
  end;
//  Applog.Msg := '  EXIT MoveOldFiles';
end;

procedure TfrmGUMAdmin.MoveToArchive(slFiles: TStrings; sDestination: string);
var
  Items: String;
  I: Integer;
begin
//  Applog.Msg := '  ENTER MoveToArchive('+slFiles.CommaText+', '+sDestination+')';

  for I := 0 to slFiles.Count - 1 do
	begin
    Items := slFiles.Strings[I];
	  TFile.Move(Items,sDestination+'\'+ExtractFilename(Items));
  end;

//  Applog.Msg := '  EXIT MoveToArchive('+slFiles.CommaText+', '+sDestination+')';
end;

procedure TfrmGUMAdmin.CopyFiles(slFiles: TStrings; sDestination: string);
var
  I: Integer;
begin
  for I := 0 to slFiles.Count - 1 do
  begin
    mFiles.Insert;
    mFiles.FieldByName('FileName').AsString := sDestination + ExtractFileName(slFiles[I]);
    mFiles.FieldByName('StartTime').AsDateTime := now;
    mFiles.FieldByName('FileSize').AsInteger := FileSize(slFiles[I]);

    TFile.Copy((slFiles[I]), (sDestination + ExtractFileName(slFiles[I])), True);

    mFiles.FieldByName('EndTime').AsDateTime := now;
    mFiles.Post;
  end;

//  Applog.Msg := '  EXIT CopyFiles('+slFiles.CommaText+', '+sDestination+')';
end;

procedure TfrmGUMAdmin.Drop1Click(Sender: TObject);
var
  I: Integer;
  sPath: String;
  sFileName: String;
begin
//  inherited;
  sPath := ShellListView.AbsolutePath+'\';
//  Applog.Msg := 'ENTER ManualDropFiles1DropFiles';
  for I := 0 to ShellListView.InnerListView.Items.Count - 1 do
  begin
    if ShellListView.InnerListView.Items[i].Selected then
    begin
      sFileName := GetPidlName(ShellListView.GetItemAbsolutePIDL(I));
      if FileExists(sFileName) then
      begin
        lbFileList.Items.Add(sFileName);
      //  Applog.Msg := '  Adding file: ' + sFileName;
      end;
    end;
  end;

  if lbFileList.Items.Count > 0 then
    btnDeployNewVersion.Enabled := True;

//  Applog.Msg := 'EXIT ManualDropFiles1DropFiles';
end;

function TfrmGUMAdmin.FileSize(const aFilename: String): Int64;
var
  info: TWin32FileAttributeData;
begin
  Result := -1;
  if NOT GetFileAttributesEx(PWideChar(aFileName), GetFileExInfoStandard, @info) then
    exit;
  Result := Int64(info.nFileSizeLow) or Int64(info.nFileSizeHigh shl 32);
end;

procedure TfrmGUMAdmin.FindFiles(FilesList: TStringList; StartDir,
  FileMask: string);
var
  SR: TSearchRec;
  DirList: TStringList;
  IsFound: Boolean;
  i: integer;
begin
  if Length(StartDir) = 0 then exit;

  if StartDir[length(StartDir)] <> '\' then StartDir := StartDir + '\';

  { Build a list of the files in directory StartDir
     (not the directories!)                         }

  IsFound := FindFirst(StartDir+FileMask, faAnyFile-faDirectory, SR) = 0;
  while IsFound do
  begin
    FilesList.Add(StartDir + SR.Name);
    IsFound := FindNext(SR) = 0;
  end;
  FindClose(SR);

  // Build a list of subdirectories
  DirList := TStringList.Create;
  IsFound := FindFirst(StartDir+'*.*', faAnyFile, SR) = 0;
  while IsFound do
  begin
    if ((SR.Attr and faDirectory) <> 0) and
         (SR.Name[1] <> '.') then
      DirList.Add(StartDir + SR.Name);
    IsFound := FindNext(SR) = 0;
  end;
  FindClose(SR);

  // Scan the list of subdirectories
  for i := 0 to DirList.Count - 1 do
    FindFiles(FilesList, DirList[i], FileMask);

  DirList.Free;
end;

function TfrmGUMAdmin.FindFilesLike(sFilePattern, sPath: string): TStrings;
{var
  i: Integer; }
begin
  //sFilePatter should be someting like 'Leads - 1.56.2.2.exe' or 'Leads.exe' etc.
//  Applog.Msg := '  ENTER FindFilesLike( ' + sFilePattern + ', ' + sPath + ')';

  with FileSearch do
  begin
    FileParams.FileMasks.Clear;
    sFilePattern := ChangeFileExt(sFilePattern, '.*');
    FileParams.FileMasks.Add(sFilePattern);
    RootDirectory := sPath;
    DirOption := doExcludeSubDirs;
    Files.Clear;
    Search;
    //    I:= files.Count; //Debug
    Result := Files;
  end; // with
//  Applog.Msg := '  EXIT FindFilesLike( ' + sFilePattern + ', ' + sPath + ')';
end;

end.
