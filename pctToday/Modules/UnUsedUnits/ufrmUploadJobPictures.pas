unit ufrmUploadJobPictures;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, JvBaseDlg, JvSelectDirectory, JvDialogs, cxGraphics,
  dxSkinsCore, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, Buttons, SsBase, StFileOp, ComCtrls,
  ShlObj, cxShellCommon, cxShellComboBox, cxShellBrowserDialog, StBrowsr,
  JvBrowseFolder, DB, DateUtils, StShlCtl, ExtCtrls{, shlwapi};

type
  TfrmUploadJobPictures = class(TForm)
    JvOpenDialog1: TJvOpenDialog;
    lbFilesToTransfer: TListBox;
    StFileOperation1: TStFileOperation;
    lvSelectFiles: TStShellListView;
    StShellTreeView1: TStShellTreeView;
    pnlFooter: TPanel;
    btnCopyPictures: TBitBtn;
    btnSelectPictures: TBitBtn;
    pnlHeader: TPanel;
    lblInstruct: TLabel;
    Splitter1: TSplitter;
    Label1: TLabel;
    StatusBar1: TStatusBar;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnSelectPicturesClick(Sender: TObject);
//    procedure cbDestinationPathPropertiesInitPopup(Sender: TObject);
    procedure btnCopyPicturesClick(Sender: TObject);
  private
    { Private declarations }
    sDestinationPathA,sDestinationPathB, sSaveToPath: String;
    function GetSeriesFolder(sNumToCheck: String): String;
  public
    { Public declarations }
    sCaller: String;
    sJobnum: String;
    sErrorID: String;
    sExternalKey: String;  // jobnum or wonum
  end;

var
  frmUploadJobPictures: TfrmUploadJobPictures;

implementation
uses udmErrors, udmGasBinder;
{$R *.dfm}

// create form
procedure TfrmUploadJobPictures.FormCreate(Sender: TObject);
var sFormRev: String;
begin
  sFormRev := '0.9';
end;

// show form
procedure TfrmUploadJobPictures.FormShow(Sender: TObject);
var sSeriesFolder, sSaveToFolder: String;
begin
  //  set paths....
  with dmGasBinder do begin
    sDestinationPathA := gasBinderPrefs.FieldValues['JobDocsServer1'];
    sDestinationPathB := gasBinderPrefs.FieldValues['JobDocsServer2'];
  end;
  // get the series foldername set the executing pathway
  sSeriesFolder := GetSeriesFolder(sExternalKey);
  // get the array to use and set the destination path
  // exists on Array A?
  if DirectoryExists(sDestinationPathA + sSeriesFolder + '\' + sExternalKey) then
    sSaveToPath := sDestinationPathA + sSeriesFolder + '\' + sExternalKey
  // no use Array B, does folder exist?
  else if not DirectoryExists(sDestinationPathB + sSeriesFolder) then begin
    CreateDir(sDestinationPathB + sSeriesFolder);
    sSaveToPath := sDestinationPathB + sSeriesFolder + '\';
  end
  // exists
  else
    sSaveToPath := sDestinationPathB + sSeriesFolder + '\';

  // see if we need to save in a sub-folder, if so... update path
  if (UpperCase(sCaller) = 'GBWORKORDERGRID.FRMWODATAENTRY.FRMJOBERRORSLIST') OR
     (UpperCase(sCaller) = 'GBWORKORDERGRID.FRMWORKORDERERRORSREPORT.FRMJOBERRORSLIST') then
       sSaveToFolder := 'CE' + sExternalKey
  else sSaveToFolder := sExternalKey;
  if not DirectoryExists(sSaveToPath + sSaveToFolder) then
    CreateDir(sSavetoPath + sSaveToFolder);
  sSaveToPath := sSaveToPath + sSaveToFolder;

  StatusBar1.Panels[0].Width := Self.Width - 5;
  StatusBar1.Panels[0].Text  := 'Caller: [' + sCaller + ']     Destination Path: [' + sSaveToPath +']';
end;

// check to see if the folder series exists for a jobnum/wonum/errorid, etc.
function TfrmUploadJobPictures.GetSeriesFolder(sNumToCheck: String): String;
var  iTopLevelFolder: Integer;
begin

  Result:= sSaveToPath + 'UNKNOWN\';

  try
    iTopLevelFolder:= StrToInt(sExternalKey); //StrToInt(sExternalKey);
    iTopLevelFolder:= (iTopLevelFolder div 1000) * 1000;  // 22310 becomes 22000
    if iTopLevelFolder > 0 then
      Result := IntToStr(iTopLevelFolder) + '\'
    else Result:= 'Under 1000\';
  except
    exit;
  end;
end;

// copy pictures
procedure TfrmUploadJobPictures.btnCopyPicturesClick(Sender: TObject);
var
  iID: Integer;
begin
  // if there are files to operate on
  if lbfilestoTransfer.Count > 0 then begin
    // copy files to destination picture folder
    stFileOperation1.Destination := sSaveToPath;
    // if copy is successful, then save link to table
    if stFileOperation1.Execute then begin
      with dmErrors do begin
        iID := qryWOErrors.FieldValues['ID'];
        qryWOErrors.Locate('ID', iID, [loCaseInsensitive]);
        dmErrors.adoCommand1.CommandText := 'Update WorkorderErrors set LinkToPDF = ''' +
          sSaveToPath + '\' + ExtractFileName(jvOpenDialog1.FileName) + ''' WHERE ID=' + IntToStr(iID);
        adoCommand1.Execute;
      end;
    end;
  end;
  btnSelectPictures.Enabled := False;
  btnCopyPictures.Enabled   := False;

  Close;
end;

// select documents
procedure TfrmUploadJobPictures.btnSelectPicturesClick(Sender: TObject);
begin
  // retrieve file list
  jvOpenDialog1.Execute;
  lbFilestoTransfer.Items      := jvOpenDialog1.Files;
  stFileOperation1.SourceFiles := jvOpenDialog1.Files;
  btnCopyPictures.Enabled      := True;
end;

// get destination path
//procedure TfrmUploadJobPictures.cbDestinationPathPropertiesInitPopup(
//  Sender: TObject);
//begin
////  jvBrowseForFolderDialog1.Execute;
////  sDestinationPath       := jvBrowseForFolderDialog1.Directory;
////  cbDestinationPath.Text := sDestinationPath;
////  btnSelectPictures.Enabled := True;
//end;

end.
