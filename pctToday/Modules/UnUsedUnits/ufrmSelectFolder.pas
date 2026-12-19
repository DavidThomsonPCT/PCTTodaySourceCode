unit ufrmSelectFolder;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxImage, dxPSCore, StdCtrls,
  cxButtons, cxLabel, cxShellListView, Buttons, ExtCtrls, ComCtrls,
  StShlCtl, SsShlDlg, dxPrnDlg, Menus, JvMenus, JvComponentBase,
  JvSystemPopup;

type
  TfrmSelectFolder = class(TForm)
    memDriveStatus: TMemo;
    StShellNavigator1: TStShellNavigator;
    StShellListView1: TStShellListView;
    pnlPictureControl: TPanel;
    btnCancel: TBitBtn;
    btnProcess: TBitBtn;
    ckbxRecurseFolders: TCheckBox;
    ckbxBatchMode: TCheckBox;
    JvSystemPopup1: TJvSystemPopup;
    mnuSystem: TJvPopupMenu;
    mitmAbout: TMenuItem;
    procedure btnProcessClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function AddFilesFromSource(srcFolder:String): TStringList;
  end;

var
  frmSelectFolder: TfrmSelectFolder;
  bInteractive, bRecurseFolders: Boolean;
  sSrcPath: String;

implementation
uses ufrmPrintImage, ufrmAbout, uAppLog;
{$R *.dfm}

procedure TfrmSelectFolder.btnProcessClick(Sender: TObject);
begin
  bInteractive := True;

  if ckbxRecurseFolders.Checked = True then
    bRecurseFolders := True;

  sSrcPath := stShellListView1.Folder.Path;

  with frmPrintImage do begin
    if lstFiles2Print = nil then  // created externally.
      lstFiles2Print := TStringList.Create
    else
      frmPrintImage.lstFiles2Print.Clear;

    AddFilesFromSource(sSrcPath);

    if lstFiles2Print.Count > 0 then begin
      frmPrintImage.Show;
//      MessageDlg('Print Operation Complete', mtInformation, [mbOK], 0);
    end
    else
      MessageDlg('No picture files found in selected folder', mtWarning, [mbOK], 0);

  end;    // with frmPrintImage do

end;

// search through the files at source srcFolder
// add all jpg's, recurse subfolders and add those jpg's also
function TfrmSelectFolder.AddFilesFromSource(srcFolder:String): TStringList;
var jpgSearch: TSearchRec;
    i: Integer;
begin
  AppLog.Msg := '->ENTER: AddFilesFromSource(' + srcFolder + ')';
  try
    // print folder contents if in batch mode
    if ckbxBatchMode.Checked then begin
      // batch mode processing
      AppLog.Msg := '->ENTER: *BATCH MODE* AddFilesFromSource(' + srcFolder + ')';
      if FindFirst(srcFolder + '\*.*', faAnyFile, jpgSearch) = 0 then begin
        Repeat
           if (jpgSearch.Attr and faDirectory > 0) then begin
             if (jpgSearch.Name = '.') or (jpgSearch.Name = '..') then
               continue
             else
               if bRecurseFolders = True then begin
                 AppLog.Msg := '  Recursing Folder: ' + srcfolder + '\' + jpgSearch.Name;
                 AddFilesFromSource(srcfolder + '\' + jpgSearch.Name)
               end
               else
                 continue;
           end
           else
             if Uppercase(ExtractFileExt(jpgSearch.Name)) = '.JPG' then begin
               frmPrintImage.lstFiles2Print.Add(srcFolder + '\' + jpgSearch.Name);
               AppLog.Msg := '  Adding file: ' + jpgSearch.Name;
             end;
           Application.ProcessMessages;
        until FindNext(jpgSearch) <> 0;
      end;
    end

    // print selected items in shelllistview.
    else begin
      AppLog.Msg := '->ENTER: *SELECTIVE MODE* AddFilesFromSource(' + srcFolder + ')';
      for i := 0 to Pred(stShellListView1.SelectedItems.Count) do begin    // Iterate
         frmPrintImage.lstFiles2Print.Add(srcFolder + '\' + stShellListView1.SelectedItems[i].DisplayName);
         AppLog.Msg := '  Adding file: '+ srcFolder + stShellListView1.SelectedItems[i].DisplayName;
      end;    // for
    end;

  finally
    // free resources
    //  memStatus.Lines.Add('  - File add complete ('+srcFolder+')');
    FindClose(jpgSearch);
    Result :=frmPrintImage.lstFiles2Print; //lstFiles;
  end;
  AppLog.Msg := '->EXIT: AddFilesFromSource';
end;

procedure TfrmSelectFolder.btnCancelClick(Sender: TObject);
begin
  AppLog.Msg := 'Closing application';
  Close;
end;

procedure TfrmSelectFolder.mitmAboutClick(Sender: TObject);
begin
  with frmAbout do begin
    frmAbout := TfrmAbout.Create(Self);
    frmAbout.lblApplicationName.Caption := ExtractFileName(Application.ExeName);
    frmAbout.lblVersion.Caption := 'Version: 1.0.0.0';
//    frmAbout.imgApplication :=
    frmAbout.memAppDescription.Lines.Clear;
    frmAbout.memAppDescription.Lines.Add('Picture Printing Utility for Human Resources.');
    frmAbout.ShowModal;
  end;    // with

end;

procedure TfrmSelectFolder.FormCreate(Sender: TObject);
begin
  AppLog := TLogFile.Create(Application);
end;

end.
