unit ufrmDocumentViewer;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, cxContainer, Vcl.Buttons, cxLabel, Winapi.ShlObj, cxShellCommon,
  cxTreeView, cxShellTreeView, cxPC, cxListView, cxShellListView, JvExForms,
  JvBaseThumbnail, JvThumbViews, JvExExtCtrls, JvThumbImage, System.UITypes,
  dxPrnDlg, Vcl.Clipbrd, cxImage, dxGDIPlusClasses, Vcl.Imaging.jpeg,
  System.Actions, Vcl.ActnList, ShellAPI, dxPSImgLnk, dxPScxDBEditorLnks,
  dxPSTextLnk, ThumbnailList, JvThumbnails, AdvSmoothImageListBox, dxUIAClasses;

type
  TcxImageAccess = class (TcxImage);

type
  TfrmDocumentViewer = class(TPCTSecureForm)
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlJobandFolders: TPanel;
    pnlSearch: TPanel;
    cxLabel1: TcxLabel;
    btnSearch: TBitBtn;
    edJobnum: TcxTextEdit;
    pcFolders: TcxPageControl;
    tsDocuments: TcxTabSheet;
    imgLstButtonGlyphs: TImageList;
    ImageList1: TImageList;
    dxPrintDialog1: TdxPrintDialog;
    cxPageControl1: TcxPageControl;
    tsOld: TcxTabSheet;
    tsNew: TcxTabSheet;
    pnlThumbs: TPanel;
    pcThumbs: TcxPageControl;
    tsThumbs: TcxTabSheet;
    pnlImages: TPanel;
    pnlImage: TPanel;
    cxImage1: TcxImage;
    pnlImageControl: TPanel;
    cbFitToWindow: TCheckBox;
    cbCenter: TCheckBox;
    ToolBar2: TToolBar;
    btnRotateLeft: TToolButton;
    btnRotateRight: TToolButton;
    ToolButton2: TToolButton;
    btnPrint: TToolButton;
    btnCopyToClipboard: TToolButton;
    btnZoomIn: TToolButton;
    ToolButton1: TToolButton;
    btnZoomOut: TToolButton;
    AdvSmoothImageListBox1: TAdvSmoothImageListBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnCopyToClipboardClick(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure cbFitToWindowClick(Sender: TObject);
    procedure cbCenterClick(Sender: TObject);
    procedure btnRotateLeftClick(Sender: TObject);
    procedure btnRotateRightClick(Sender: TObject);
    procedure btnZoomOutClick(Sender: TObject);
    procedure btnZoomInClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cxImage1StartDrag(Sender: TObject; var DragObject: TDragObject);
    procedure cxImage1DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure cxPageControl1Click(Sender: TObject);
    procedure AdvSmoothImageListBox1ItemSelect(Sender: TObject;
      itemindex: Integer);
    procedure AdvSmoothImageListBox1ItemDblClick(Sender: TObject;
      itemindex: Integer);
  private
    { Private declarations }
    FJobDocsServer1, FJobDocsServer2: String;
    ShellTreeView : TcxShellTreeView;
    ShellListView : TcxShellListView;
    FPicture: TPicture;
    FStartPos: TPoint;
    FDefaultFolder: String;
    FJobNum: integer;
    procedure GetJobDocsServers;
    procedure PrintFileList(const aPrintList: TStringList);
    procedure TreeViewChange(Sender: TObJect; Node: TTreeNode);
    procedure LoadImages(const sFolder: String);
  public
    { Public declarations }
    property JobNum: integer read FJobNum write FJobNum;
    property DefaultFolder: String read FDefaultFolder write FDefaultFolder;
  end;

var
  frmDocumentViewer: TfrmDocumentViewer;

implementation

uses uGasBinder, udmGASBinder, ufrmProgress;

{$R *.dfm}

procedure TfrmDocumentViewer.AdvSmoothImageListBox1ItemDblClick(
  Sender: TObject; itemindex: Integer);
begin
  inherited;
  if cxPageControl1.ActivePageIndex = 0 then
  begin
    if AdvSmoothImageListBox1.Items[itemindex].Location <> '' then cxImage1.Picture.Loadfromfile(AdvSmoothImageListBox1.Items[itemindex].Location);
    cbFitToWindowClick(Self);
    FPicture.Assign(cxImage1.Picture);
    ToolBar2.Enabled := True;
  end
  else
  begin
    ShellExecute(Handle,'open', PChar(AdvSmoothImageListBox1.Items[itemindex].Location), nil, nil, SW_SHOWNORMAL);
  end;
end;

procedure TfrmDocumentViewer.AdvSmoothImageListBox1ItemSelect(Sender: TObject;
  itemindex: Integer);
begin
  inherited;
  ShowStatusMsg('Viewing File: ' + ExtractFilename(AdvSmoothImageListBox1.Items[itemindex].Location));
end;

procedure TfrmDocumentViewer.btnCopyToClipboardClick(Sender: TObject);
var
  AFormat: Word;
  AData: THandle;
  APalette: HPalette;
begin
  inherited;
  cxImage1.Picture.SaveToClipboardFormat(AFormat, AData, APalette);
  if (AData <> 0) then
  begin
    with Clipboard do
    begin
      Open;
      SetAsHandle(AFormat, AData);
      Close;
    end;
  end;
end;

procedure TfrmDocumentViewer.btnPrintClick(Sender: TObject);
var
  lstFiles2Print: TStringList;
  idx: integer;
begin
  inherited;
  idx := AdvSmoothImageListBox1.SelectedItemIndex;
  dxComponentPrinter1Link1.PrinterPage.PageFooter.CenterTitle.Clear;
  lstFiles2Print := TStringList.Create;
  lstFiles2Print.Clear;
  lstFiles2Print.Add(AdvSmoothImageListBox1.Items[idx].Location);
  PrintFileList(lstFiles2Print);
  lstFiles2Print.Free;
end;

procedure TfrmDocumentViewer.btnRotateLeftClick(Sender: TObject);
var
  ABitmap: TcxAlphaBitmap;
  APngImage: TdxPNGImage;
begin
  inherited;
  ABitmap := TcxAlphaBitmap.CreateSize(cxImage1.Picture.Width, cxImage1.Picture.Height, True);
  ABitmap.Canvas.Draw(0, 0, cxImage1.Picture.Graphic);
  ABitmap.Rotate(raPlus90);

  APngImage := TdxPNGImage.CreateFromBitmap(ABitmap);
  cxImage1.Picture.Graphic := APngImage;

  APngImage.Free;
  ABitmap.Free;
end;

procedure TfrmDocumentViewer.btnSearchClick(Sender: TObject);
var
  stTopFolder, sJobFolder: String;
  intJobnum: Integer;
begin
  inherited;

  if edJobnum.Text = '' then Abort;

  ShellTreeView.Root.BrowseFolder := bfCustomPath;

  if Pos('-', edJobNum.Text) = 0 then
  begin
    intJobNum  := StrToIntDef(edJobNum.Text,0);
    sJobFolder := edJobNum.Text;
  end
  else
  begin
    intJobNum  := StrToInt(LeftStr(edJobNum.Text, (Pos('-', edJobNum.Text)-1)));
    sJobFolder := Copy(edJobNum.Text, Pos('-', edJobNum.Text) +1, Length(edJobNum.Text));

    try
      sJobFolder := edJobNum.Text;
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
    stTopFolder := stTopFolder + '\' + sJobFolder;
    if DirectoryExists(stTopFolder) then
      ShellTreeView.Root.CustomPath := stTopFolder
    else
    begin
      MessageDlg('Jobs picture folder not found !', mtError, [mbOK], 0);
      edJobnum.Text := '';
    end;
  end
  else
    ShellTreeView.Root.CustomPath := stTopFolder;
end;

procedure TfrmDocumentViewer.cbCenterClick(Sender: TObject);
begin
  inherited;
//  cxImage1.Center := cbCenter.Checked;
end;

procedure TfrmDocumentViewer.cbFitToWindowClick(Sender: TObject);
begin
  inherited;
  if cbFitToWindow.Checked then
  begin
    cxImage1.Properties.FitMode := ifmStretch;
    cxImage1.Align := alClient;
  end
  else
  begin
    cxImage1.Properties.FitMode := ifmNormal;
    cxImage1.Align := alNone;
  end;
end;

procedure TfrmDocumentViewer.cxImage1DragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);

  function GetScrollCode(ADelta: Integer): TScrollCode;
  begin
    if ADelta < 0 then
      Result := scLineUp
    else
      Result := scLineDown;
  end;

var
  DeltaX, DeltaY: Integer;
  APoint: TPoint;
  ADir: TcxDirection;
begin
  APoint := GetMouseCursorPos;
  DeltaX := APoint.X - FStartPos.X;
  DeltaY := APoint.Y - FStartPos.Y;
  if DeltaX < 0 then
    ADir := dirRight
  else
    ADir := dirLeft;
  if DeltaX <> 0 then
    cxImage1.ScrollContent(ADir);
  if DeltaY < 0 then
    ADir := dirUp
  else
    ADir := dirDown;
  if DeltaY <> 0 then
    cxImage1.ScrollContent(ADir);
  FStartPos := GetMouseCursorPos;
end;

procedure TfrmDocumentViewer.cxImage1StartDrag(Sender: TObject;
  var DragObject: TDragObject);
begin
  inherited;
  FStartPos := GetMouseCursorPos;
end;

procedure TfrmDocumentViewer.cxPageControl1Click(Sender: TObject);
begin
  inherited;
  if cxPageControl1.ActivePageIndex = 0 then
  begin
    pnlThumbs.Parent := tsOld;
    pnlThumbs.Align := alLeft;
    pnlThumbs.Width := 350;
    AdvSmoothImageListBox1.Columns := 4;

    pnlImages.Parent := tsOld;
    pnlImages.Align := alClient;
    pnlImages.Visible := True;
  end
  else
  begin
    pnlImages.Visible := False;
    pnlThumbs.Parent := tsNew;
    pnlThumbs.Align := alClient;
    AdvSmoothImageListBox1.Columns := 10;
  end;
end;

procedure TfrmDocumentViewer.FormCreate(Sender: TObject);
begin
  FormRev := '1.0w';
  inherited;
  try
    AppLog.Msg   := ' Before In Doc Viewer Create ';
    FPicture := TPicture.Create;
    ShellTreeView := TcxShellTreeView.Create(Self);
    ShellTreeView.Parent := tsDocuments;
    ShellTreeView.Height := 150;
    ShellTreeView.Align := alTop;
    ShellTreeView.AutoExpand := True;
    ShellTreeView.DragDropSettings.DefaultDropEffect := deCopy;
    ShellTreeView.HideSelection := False;
    ShellTreeView.Indent := 19;
    ShellTreeView.Options.ShowNonFolders := False;
    ShellTreeView.RightClickSelect := True;
    ShellTreeView.Root.BrowseFolder := bfDrives;
    ShellTreeView.Style.Color := clWindow;
    ShellTreeView.TreeHotTrack := True;

    ShellListView := TcxShellListView.Create(Self);
    ShellListView.Parent := tsDocuments;
    ShellListView.Hint := 'Select document...';
    ShellListView.Align := alClient;
  //  ShellListView.IconOptions.Arrangement := [iaLeft];
    ShellListView.IconOptions.AutoArrange := True;
    ShellListView.ParentShowHint := False;
    ShellListView.Root.BrowseFolder :=  bfDrives;
    ShellListView.ShowHint := True;
    ShellListView.ViewStyle := vsList;

    ShellTreeView.ShellListView := ShellListView;

    ShellTreeView.OnChange := TreeViewChange;
    AppLog.Msg   := ' After In Doc Viewer Create ';
  except on E: Exception do
  end;
end;

procedure TfrmDocumentViewer.FormDestroy(Sender: TObject);
begin
  inherited;
  FPicture.Free;
  ShellTreeView.Free;
  ShellListView.Free;
end;

procedure TfrmDocumentViewer.FormShow(Sender: TObject);
begin
  inherited;
  AppLog.Msg   := ' Show start ';
  GetJobDocsServers;

  if FJobNum <> 0 then
  begin
    edJobNum.Text := IntToStr(FJobNum);
    edJobnum.SetFocus;
    btnSearchClick(Self);
  end
  else
  if Length(FDefaultFolder) <> 0 then
  begin
    AppLog.Msg   := ' Default Start - '+ FDefaultFolder;
    ShellTreeView.Root.BrowseFolder := bfCustomPath;
    ShellTreeView.Root.CustomPath := FDefaultFolder;
    AppLog.Msg   := ' Default custom path ';
    if DirectoryExists(FDefaultFolder) then LoadImages(FDefaultFolder);
  end;
end;

procedure TfrmDocumentViewer.GetJobDocsServers;
begin
  if not(dmGasBinder.gasBinderPrefs.Active) then dmGasBinder.gasBinderPrefs.Open;
  FJobDocsServer1 := dmGasBinder.gasBinderPrefs.FieldValues['JobDocsServer1'];
  FJobDocsServer2 := dmGasBinder.gasBinderPrefs.FieldValues['JobDocsServer2'];
  dmGasBinder.gasBinderPrefs.Close;
end;

procedure TfrmDocumentViewer.LoadImages(const sFolder: String);
var
  ext: string;
begin
  AdvSmoothImageListBox1.Items.BeginUpdate;
  ext := '*.*';
  AdvSmoothImageListBox1.Items.Clear;
  AdvSmoothImageListBox1.AddImageLocationsFromFolder(sfolder + '\' + ext);
  AdvSmoothImageListBox1.Items.EndUpdate;

  if AdvSmoothImageListBox1.Items.Count > 0 then
  begin
    AdvSmoothImageListBox1.SelectedItemIndex := 0;
  end;
  AdvSmoothImageListBox1.SetFocus;
end;

procedure TfrmDocumentViewer.PrintFileList(const aPrintList: TStringList);
var
  i,j: Integer;
  sPicCaption: String;
begin

  // if get print info from user then execute
  if dxPrintDialog1.execute then
  begin
    // setup the progress form
    frmProgress := TfrmProgress.Create(Self);
    with frmProgress do
    begin
       UseLog := False;
       lblCaption.Caption := 'Print Progress...';
       lblStatement.Caption := 'Printing the picture you selected...';
       ProgressBar.StepBy(1);
       ProgressBar.Min := 0;
       ProgressBar.Position := 0;
       ProgressBar.Max := aPrintList.Count;
       Show;
    end; // with frmProgress

    // print the files
    for i := 0 to aPrintList.Count - 1 do
    begin
      dxComponentPrinter1Link1.PrinterPage.PageFooter.CenterTitle.Clear;
      sPicCaption := ExtractFileName(aPrintList[i]);
      for j := Length(sPicCaption) downto 1 do
      begin
        if sPicCaption[j] = '.' then
        begin
          sPicCaption := Copy(sPicCaption, 0, j-1);
          break;
        end;
      end;

      dxComponentPrinter1Link1.PrinterPage.PageFooter.CenterTitle.Add(sPicCaption);
      ShowStatusMsg('Printing (' + IntToStr(i + 1) + ' of ' + IntToStr(aPrintList.Count) + ') - ' + aPrintList[i]);
      dxComponentPrinter1.PrintEx(pnAll, 1, False, dxComponentPrinter1Link1);

      frmProgress.ProgressBar.StepIt;
      frmProgress.Update;
    end; // for

    FreeAndNil(frmProgress);
  end;
end;

procedure TfrmDocumentViewer.btnZoomOutClick(Sender: TObject);
var
  ABitmap: TBitmap;
  AScrollPosX, AScrollPosY: Integer;
begin
  cxImage1.Properties.FitMode := ifmNormal;
  cxImage1.Align := alNone;

  with TcxImageAccess(cxImage1) do
  begin
    AScrollPosX := Round(HScrollBar.Position / 1.1);
    AScrollPosY := Round(VScrollBar.Position / 1.1);
  end;

  ABitmap := TBitmap.Create;
  ABitmap.Width := Round(cxImage1.Picture.Width / 1.1);
  ABitmap.Height := Round(cxImage1.Picture.Height / 1.1);
  ABitmap.Canvas.StretchDraw(Rect(0, 0, ABitmap.Width, ABitmap.Height), FPicture.Graphic);
  cxImage1.Picture.Bitmap.Assign(ABitmap);
  ABitmap.Free;

  with TcxImageAccess(cxImage1) do
  begin
    Scroll(sbHorizontal, scTrack, AScrollPosX);
    Scroll(sbVertical, scTrack, AScrollPosY);
  end;
end;

procedure TfrmDocumentViewer.btnZoomInClick(Sender: TObject);
var
  ABitmap: TBitmap;
  AScrollPosX, AScrollPosY: Integer;
begin
  cxImage1.Properties.FitMode := ifmNormal;
  cxImage1.Align := alNone;

  with TcxImageAccess(cxImage1) do
  begin
    AScrollPosX := Round(HScrollBar.Position * 1.1);
    AScrollPosY := Round(VScrollBar.Position * 1.1);
  end;

  ABitmap := TBitmap.Create;
  ABitmap.Width := Round(cxImage1.Picture.Width * 1.1);
  ABitmap.Height := Round(cxImage1.Picture.Height * 1.1);
  ABitmap.Canvas.StretchDraw(Rect(0, 0, ABitmap.Width, ABitmap.Height), FPicture.Graphic);
  cxImage1.Picture.Bitmap.Assign(ABitmap);
  ABitmap.Free;

  with TcxImageAccess(cxImage1) do
  begin
    Scroll(sbHorizontal, scTrack, AScrollPosX);
    Scroll(sbVertical, scTrack, AScrollPosY);
  end;
end;

procedure TfrmDocumentViewer.btnRotateRightClick(Sender: TObject);
var
  ABitmap: TcxAlphaBitmap;
  APngImage: TdxPNGImage;
begin
  inherited;
  ABitmap := TcxAlphaBitmap.CreateSize(cxImage1.Picture.Width, cxImage1.Picture.Height, True);
  ABitmap.Canvas.Draw(0, 0, cxImage1.Picture.Graphic);
  ABitmap.Rotate(raMinus90);

  APngImage := TdxPNGImage.CreateFromBitmap(ABitmap);
  cxImage1.Picture.Graphic := APngImage;

  APngImage.Free;
  ABitmap.Free;
end;

procedure TfrmDocumentViewer.TreeViewChange(Sender: TObJect; Node: TTreeNode);
begin
  LoadImages(ShellTreeView.AbsolutePath);
end;

end.

