unit ufrmViewImage;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinsDefaultPainters, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, StdCtrls,
  dxPSCore, dxPSGraphicLnk, dxPScxEditorLnks, cxControls, cxContainer, cxEdit,
  cxImage, mcmThumbnail, Buttons,  dxPrnDlg, JvArrowButton, jpeg;

type
  TfrmViewImage = class(TPCTSecureForm)
    lblFilePrinting: TLabel;
    cxImage1: TcxImage;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TcxImageReportLink;
    mcmThumbView1: TmcmThumbView;
    btnPrint: TJvArrowButton;
    PopPrintBtnMenu: TPopupMenu;
    PrintDisplayedPicture1: TMenuItem;
    PrintAllPictures1: TMenuItem;
    procedure btnPrint0Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure PrintAllPictures1Click(Sender: TObject);
    procedure PrintDisplayedPicture1Click(Sender: TObject);
    procedure mcmThumbView1LoadImage(Sender: TObject; Filename: string;
      PageNumber: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    lstFiles2Print: TStringList;
    sFolderToView: ShortString;
    procedure LoadFileList(dirBasePath:ShortString);
    procedure PrintFileList;
    
  end;

var
  frmViewImage: TfrmViewImage;

implementation
uses ufrmProgress, ufrmAbout;
{$R *.dfm}

// create form
procedure TfrmViewImage.FormCreate(Sender: TObject);
begin
  FormRev := '0.9';
  inherited; 
  
  lstFiles2Print := TStringList.Create; 
end;

// show form
procedure TfrmViewImage.FormShow(Sender: TObject);
var sFilename: shortstring;
begin
  inherited;
  // form show                    
  mcmThumbView1.Dir := sFolderToView;
  lblFilePrinting.Visible := False;
end;

// close form
procedure TfrmViewImage.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(lstFiles2Print);
  Action := caFree;
end;

// Print the list of images
procedure TfrmViewImage.btnPrint0Click(Sender: TObject);
begin
  inherited;
  LoadFileList(sFolderToView);
  PrintFileList;
end;

// load image into viewer
procedure TfrmViewImage.mcmThumbView1LoadImage(Sender: TObject;
  Filename: string; PageNumber: Integer);
begin
  inherited;
  cxImage1.Picture.LoadFromFile(Filename);
end;

// show about box.
procedure TfrmViewImage.mitmAboutClick(Sender: TObject);
begin
  inherited;
  // show about box.
  frmAbout.Create(Self);
  frmAbout.lblApplicationName.Caption := 'pctFileViewer';
  frmAbout.Caption := 'PCT''s Image Viewer and Manipulation Application.';
  frmAbout.lblVersion.Caption := FormRev;
  
end;

// load the filelist from the
procedure TfrmViewImage.LoadFileList(dirBasePath: ShortString);
var SearchResult: TSearchRec;
    sPreviousDir: ShortString;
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
procedure TfrmViewImage.PrintAllPictures1Click(Sender: TObject);
begin
  inherited;
  lstFiles2Print.Clear;
  LoadFileList(sFolderToView);
  PrintFileList;
end;

// print the displayed picture
procedure TfrmViewImage.PrintDisplayedPicture1Click(Sender: TObject);
var i,j: Integer;
    sPicCaption: String;
begin
  inherited;
  dxComponentPrinter1Link1.PrinterPage.PageFooter.CenterTitle.Clear;
//  sPicCaption := ExtractFileName(lstFiles2Print[i]);
//
//  for j := Length(sPicCaption) downto 1 do
//    if sPicCaption[j] = '.' then begin
//      sPicCaption := Copy(sPicCaption, 0, j-1);
//      break;
//    end;

  dxComponentPrinter1Link1.PrinterPage.PageFooter.CenterTitle.Add(sPicCaption);
  dxComponentPrinter1.PrintEx(pnAll, 1, False, frmViewImage.dxComponentPrinter1Link1);  
end;

procedure TfrmViewImage.PrintFileList;
var i,j: Integer;
    sPicCaption: String;
begin
   // setup the progress form
  frmProgress := TfrmProgress.Create(Self); 
  with frmProgress do begin
     UseLog := False;
     lblCaption.Caption := 'Printing Pictures...';
     lblStatement.Caption := 'PixPrint is printing the pictures you selected...';
     ProgressBar.StepBy(1);
     ProgressBar.Min := 0;
     ProgressBar.Position := 0;
     ProgressBar.Max := lstFiles2Print.Count;
     Show;
  end; // with frmProgress

  // print the files
  for i := 0 to lstFiles2Print.Count - 1 do begin         // Iterate file list
    cxImage1.Picture.LoadFromFile(lstFiles2Print[i]);       // assign to Image
    dxComponentPrinter1Link1.PrinterPage.PageFooter.CenterTitle.Clear;
    sPicCaption := ExtractFileName(lstFiles2Print[i]);

    for j := Length(sPicCaption) downto 1 do
      if sPicCaption[j] = '.' then begin
        sPicCaption := Copy(sPicCaption, 0, j-1);
        break;
      end;

    dxComponentPrinter1Link1.PrinterPage.PageFooter.CenterTitle.Add(sPicCaption);
    lblFilePrinting.Caption := 'Printing (' + IntToStr(i + 1) + ' of ' + IntToStr(lstFiles2Print.Count) + ') - ' + lstFiles2Print[i];
    frmViewImage.Invalidate;

    dxComponentPrinter1.PrintEx(pnAll, 1, False, frmViewImage.dxComponentPrinter1Link1);

    frmProgress.ProgressBar.StepIt;
    frmProgress.Update;
  end; // for

  FreeAndNil(frmProgress);
end;

end.
