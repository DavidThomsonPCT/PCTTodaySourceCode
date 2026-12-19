unit ufrmDocViewer;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, StdCtrls,
  dxPSCore, dxPSGraphicLnk, dxPScxEditorLnks, cxControls, cxContainer, cxEdit,
  cxImage, Buttons,  dxPrnDlg, JvArrowButton, jpeg,
  cxLabel, cxTextEdit, cxDBEdit, ImgList, ToolWin,
  strUtils, ShlObj, cxShellCommon, cxShellTreeView, cxSplitter,
  dxSkinscxPCPainter, cxPC, cxShellListView, dxPSContainerLnk,
  cxTrackBar, Clipbrd, olectnrs, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxEditorProducers,
  dxPScxExtEditorProducers, JvExForms, JvBaseThumbnail, JvThumbViews,
  System.ImageList, cxClasses, cxListView, cxTreeView, dxPSImgLnk, JvExExtCtrls,
  JvImage, JvThumbImage, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, System.UITypes;

type
  TfrmDocViewer = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    imgLstButtonGlyphs: TImageList;
    pnlEdit: TPanel;
    pnlFiles: TPanel;
    pnlSearch: TPanel;
    cxLabel1: TcxLabel;
    btnSearch: TBitBtn;
    edJobnum: TcxTextEdit;
    cxShellTreeView1: TcxShellTreeView;
    cxPageControl1: TcxPageControl;
    pgImages: TcxTabSheet;
    pgDocuments: TcxTabSheet;
    cxShellListView1: TcxShellListView;
    mitmAbout1: TMenuItem;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    pnlImageBackground: TPanel;
    pnlImage: TPanel;
    pnlImageControl: TPanel;
    cbCenter: TCheckBox;
    cbFitToWindow: TCheckBox;
    ToolBar1: TToolBar;
    btnPrint: TToolButton;
    dxPrintDialog1: TdxPrintDialog;
    btnCopyToClipboard: TToolButton;
    Panel1: TPanel;
    cxPageControl2: TcxPageControl;
    ThumbView1: TJvThumbView;
    AngleGr: TRadioGroup;
    ScrollBox1: TScrollBox;
    ThumbImage1: TJvThumbImage;
    procedure btnPrint0Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure PrintAllPictures1Click(Sender: TObject);
    procedure PrintDisplayedPicture1Click(Sender: TObject);
    procedure mcmThumbView1LoadImage(Sender: TObject; Filename: string;
      PageNumber: Integer);
    procedure btnSearchClick(Sender: TObject);
    procedure cxShellTreeView1Click(Sender: TObject);
    procedure mitmAbout1Click(Sender: TObject);
    procedure jvImage1MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure rsScaleChange(Sender : TObject);
    procedure cbFitToWindowClick(Sender: TObject);
    procedure cbCenterClick(Sender: TObject);
    procedure jvImage1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure jvImage1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure btnCopyToClipboardClick(Sender: TObject);
    procedure AngleGrClick(Sender: TObject);
    procedure ThumbView1DblClick(Sender: TObject);
    procedure ThumbView1Click(Sender: TObject);
    procedure cxShellTreeView1Change(Sender: TObject; Node: TTreeNode);
    procedure btnRotateLeftClick(Sender: TObject);
    procedure tmrCheckUpdateTimer(Sender: TObject);
  private
    { Private declarations }
    lstFiles2Print: TStringList;
    bCanMoveImage: Boolean;
    FJobDocsServer1, FJobDocsServer2: String;
    procedure GetJobDocsServers;
  public
    { Public declarations }
    sSender: String;  // Calling form
    sFolderToView: String;
    sJobNum, sErrorID: String;
    sPicCaption: String;
    PicClipBoard: TClipboard;
    procedure LoadFileList(dirBasePath: String);
    procedure PrintFileList;
  end;

var
  frmDocViewer: TfrmDocViewer;

implementation

uses ufrmProgress, ufrmAbout, udmgasbinder, uVersioning;
{$R *.dfm}

// create form
procedure TfrmDocViewer.FormCreate(Sender: TObject);
begin
  FormRev := '2.0a';
  inherited;
  lstFiles2Print := TStringList.Create;
  PicClipBoard := TClipboard.Create;
  bCanMoveImage := False;
end;

// show form
procedure TfrmDocViewer.FormShow(Sender: TObject);
begin
  inherited;

  // if we are given a jobnum then show it
  if sFolderToView = '' then
  begin
    cxShellTreeView1.Root.BrowseFolder := bfDrives;
    pnlSearch.Visible := True;
    if sJobnum <> '' then
      btnSearchClick(Self);
    edJobnum.SetFocus;
  end
  // otherwise work on folder to view
  else
  begin
    pnlSearch.Visible := False;
    cxShellTreeView1.Root.BrowseFolder := bfCustomPath;
    cxShellTreeView1.Root.CustomPath := sFolderToView;
    ThumbView1.Directory := sFolderToView;
  end;
  GetJobDocsServers;
  cxShellTreeView1.InnerTreeView.ReadOnly := True;
  pgDocuments.Visible := True;
  pgImages.Visible := True;
end;


procedure TfrmDocViewer.GetJobDocsServers;
begin
  if not(dmGasBinder.gasBinderPrefs.Active) then dmGasBinder.gasBinderPrefs.Open;
  FJobDocsServer1 := dmGasBinder.gasBinderPrefs.FieldValues['JobDocsServer1'];
  FJobDocsServer2 := dmGasBinder.gasBinderPrefs.FieldValues['JobDocsServer2'];
  dmGasBinder.gasBinderPrefs.Close;
end;

// mouse move reactions
procedure TfrmDocViewer.jvImage1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  bCanMoveImage := True;
  Cursor := crDrag;
end;

procedure TfrmDocViewer.jvImage1MouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
  ShowStatusMsg('(x,y) = ' + IntToStr(X) + ', ' + IntToStr(Y));
  if not(bCanMoveImage) then exit;
end;

procedure TfrmDocViewer.jvImage1MouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  bCanMoveImage := False;
  Cursor        := crCross;
end;

procedure TfrmDocViewer.btnSearchClick(Sender: TObject);
var
  stTopFolder, sJobFolder: String;
  intJobnum: Integer;
begin
  inherited;

  if (sJobnum = '') AND (edJobnum.Text = '') then
    Abort;

  cxShellTreeView1.Root.BrowseFolder := bfCustomPath;

  // sJobnum is set by external applications other than gmDocViewer.
  // we need to set the edit object so the form can use it.
  if sJobnum <> '' then
    edJobnum.Text := sJobnum;

  if Pos('-', edJobNum.Text) = 0 then begin
    intJobNum  := StrToInt(edJobNum.Text);
    sJobFolder := edJobNum.Text;
  end
  else begin
    intJobNum  := StrToInt(LeftStr(edJobNum.Text, (Pos('-', edJobNum.Text)-1)));
    sJobFolder := Copy(edJobNum.Text, Pos('-', edJobNum.Text) +1, Length(edJobNum.Text));

    try
      // if part is numeric, then use job and part (addons)
      sJobFolder := edJobNum.Text;
    except
      // otherwise, part is alpha... it is a split, do not use.
      sJobFolder := IntToStr(intJobNum);
    end;
  end;

  // locate the array to use.
//  stTopFolder := dmGasBinder.gasBinderPrefs.FieldValues['JobDocsServer1'];
  stTopFolder := FJobDocsServer1;
  stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
  stTopFolder := stTopFolder + '\' + sJobFolder; //InttoStr(intJobnum);

  // if destination folder does not exist in old array, then reset to new array
  if not DirectoryExists(stTopFolder) then
  begin
//    stTopFolder := dmGasBinder.gasBinderPrefs.FieldValues['JobDocsServer2'];
    stTopFolder := FJobDocsServer2;
    stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
    stTopFolder := stTopFolder + '\' + sJobFolder; //InttoStr(intJobnum);
    if DirectoryExists(stTopFolder) then
      cxShellTreeView1.Root.CustomPath := stTopFolder
    else
    begin
      MessageDlg('Jobs picture folder not found !', mtError, [mbOK], 0);
      edJobnum.Text := '';
    end;
  end
  else
    cxShellTreeView1.Root.CustomPath := stTopFolder;

  Thumbview1.Directory := '';
  Thumbview1.Invalidate;
  cxpageControl1.ActivePage := pgImages;
end;

procedure TfrmDocViewer.rsScaleChange(Sender : TObject);
begin
  // Scale/zoom image in and out.
//  if Assigned(jvImage1) then begin
//    if TComponent(Sender).Name = 'trackbarZoom' then
//      jvImage1.Scale := trackbarZoom.Position
//    else
//    jvImage1.Scale := rsScale.Value;
//      jvImage1Change(Sender);
end;

// scrollBarChange
procedure TfrmDocViewer.ThumbView1Click(Sender: TObject);
begin
  inherited;
  ShowStatusMsg('Viewing File: ' + ExtractFilename(tjvThumbView(Sender).SelectedFile));
end;

procedure TfrmDocViewer.ThumbView1DblClick(Sender: TObject);
begin
  inherited;
  if tjvThumbView(Sender).SelectedFile <> '' then
    thumbimage1.Loadfromfile(tjvThumbView(Sender).SelectedFile);
  cbFitToWindowClick(Self);
end;

procedure TfrmDocViewer.tmrCheckUpdateTimer(Sender: TObject);
begin
  inherited;

end;

// TFormImageCtrl.rsScaleChange.

procedure TfrmDocViewer.cbCenterClick(Sender: TObject);
begin
  inherited;
  ThumbImage1.Center := cbCenter.Checked;
end;

procedure TfrmDocViewer.cbFitToWindowClick(Sender: TObject);
begin
  inherited;
  if cbFitToWindow.Checked then
  begin
    ThumbImage1.Stretch := True;
    ThumbImage1.Align := alClient;
  end
  else
  begin
    ThumbImage1.Stretch := False;
    ThumbImage1.Align := alNone;
  end;
end;

procedure TfrmDocViewer.cxShellTreeView1Change(Sender: TObject;
  Node: TTreeNode);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sFolderToView := cxShellTreeView1.AbsolutePath;
  Thumbview1.Directory := sFolderToView+'\';
  Screen.Cursor := crDefault;
end;

procedure TfrmDocViewer.cxShellTreeView1Click(Sender: TObject);
begin
  inherited;
end;

// close the form
procedure TfrmDocViewer.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  lstFiles2Print.Free;
  PicClipBoard.Free;
  inherited;
//  FreeAndNil(lstFiles2Print);
//  FreeAndNil(PicClipBoard);
//  ThumbImage1.Image.Clear;
//  Action := caHide;
end;

// copy image to clipboard
procedure TfrmDocViewer.AngleGrClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ThumbImage1.Angle := TAngle(anglegr.ItemIndex);
  Screen.Cursor := crDefault;
end;

procedure TfrmDocViewer.btnCopyToClipboardClick(Sender: TObject);
var
  AFormat: Word;
  AData: THandle;
  APalette: HPalette;
begin
  inherited;
  ThumbImage1.Picture.SaveToClipboardFormat(AFormat, AData, APalette);
  // saved in CF_DIB format.. AData contains the bitmap
  if (AData <> 0) then
    with Clipboard do begin
      Open;
      SetAsHandle(AFormat, AData);
      Close;
    end;
end;

// Print the list of images
procedure TfrmDocViewer.btnPrint0Click(Sender: TObject);
begin
  inherited;
  ShowStatusMsg('Loading Files...');
  LoadFileList(sFolderToView);
  ShowStatusMsg('Printing...');
  PrintFileList;
end;

procedure TfrmDocViewer.btnRotateLeftClick(Sender: TObject);
begin
  inherited;
end;

// load image into viewer
procedure TfrmDocViewer.mcmThumbView1LoadImage(Sender: TObject;
  Filename: string; PageNumber: Integer);
begin
  inherited;
end;

// show about box.
procedure TfrmDocViewer.mitmAbout1Click(Sender: TObject);
begin
  inherited;

  frmAbout := TfrmAbout.Create(Self);
  with frmAbout do begin
    frmAbout.Caption := 'PCT''s Document Viewer.';
    frmAbout.lblApplicationName.Caption := 'pctDocumentViewer';
    frmabout.lblVersion.Caption := 'Revision ' + FormRev;
    with memAppDescription.Lines do begin
      Clear;
      Add('This form allows viewing of external documents that are linked to.');
      Add('jobs.');
    end;
    ShowModal;
  end;
  FreeAndNil(frmAbout);

end;

// load the filelist from the
procedure TfrmDocViewer.LoadFileList(dirBasePath: String);
var
  SearchResult: TSearchRec;
  sPreviousDir: String;
begin
  // find all .jpg
  sPreviousDir := GetCurrentDir;       // retrieve users current folder
  SetCurrentDir(sFolderToView);        // set folder to picture folder
  if FindFirst('*.jpg', faAnyFile, SearchResult) = 0 then begin  // find files
    repeat
      lstFiles2Print.Add(SearchResult.Name);
    until FindNext(SearchResult) <> 0;
  end;
  FindClose(SearchResult);             // close find
  SetCurrentDir(sPreviousDir);         // return to users folder
end;

// print the list of files
procedure TfrmDocViewer.PrintAllPictures1Click(Sender: TObject);
begin
  inherited;
end;

// print the displayed picture
procedure TfrmDocViewer.PrintDisplayedPicture1Click(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1Link1.PrinterPage.PageFooter.CenterTitle.Clear;

  lstFiles2Print.Clear;
  lstFiles2Print.Add(ThumbView1.SelectedFile);
  PrintFileList;
end;

procedure TfrmDocViewer.PrintFileList;
var
  i,j: Integer;
  sPicCaption: String;
begin

  // if get print info from user then execute
  if dxPrintDialog1.execute then
  begin
    // setup the progress form
    frmProgress := TfrmProgress.Create(Self);
    with frmProgress do begin
       UseLog := False;
       lblCaption.Caption := 'Print Progress...';
       lblStatement.Caption := 'Printing the picture you selected...';
       ProgressBar.StepBy(1);
       ProgressBar.Min := 0;
       ProgressBar.Position := 0;
       ProgressBar.Max := lstFiles2Print.Count;
       Show;
    end; // with frmProgress

    // print the files
    for i := 0 to lstFiles2Print.Count - 1 do
    begin         // Iterate file list
//      mcmImageCtrl1.Image.FileOpen(lstFiles2Print[i]);
      dxComponentPrinter1Link1.PrinterPage.PageFooter.CenterTitle.Clear;
      // generate the pictures caption from the filename
      sPicCaption := ExtractFileName(lstFiles2Print[i]);
      for j := Length(sPicCaption) downto 1 do
      begin
        if sPicCaption[j] = '.' then
        begin
          sPicCaption := Copy(sPicCaption, 0, j-1);
          break;
        end;
      end;

      dxComponentPrinter1Link1.PrinterPage.PageFooter.CenterTitle.Add(sPicCaption);
      ShowStatusMsg('Printing (' + IntToStr(i + 1) + ' of ' + IntToStr(lstFiles2Print.Count) + ') - ' + lstFiles2Print[i]);
      dxComponentPrinter1.PrintEx(pnAll, 1, False, frmDocViewer.dxComponentPrinter1Link1);

      frmProgress.ProgressBar.StepIt;
      frmProgress.Update;
    end; // for

    FreeAndNil(frmProgress);
  end;
end;

end.
