unit ufrmUploadDocs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, JvExExtCtrls, JvImage, ImgList, JvImageList,
  JvExControls, JvComponent, JvImageSquare, cxControls, cxContainer,
  cxEdit, cxImage, SsBase, StFileOp, StDrop, cxShellBrowserDialog,
  JvDialogs, StrUtils, dxSkinsCore, dxSkinsDefaultPainters, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinGlassOceans, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinSilver, dxSkinStardust, dxSkinSummer2008, dxSkinValentine,
  dxSkinXmas2008Blue, Buttons, uPCTSecureForm, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvGradient, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSpringTime,
  cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.AppEvnts;

type
  TfrmUploadJobDocs = class(TPCTSecureForm)
    pnlButtons: TPanel;
    lblJobNum: TLabel;
    edtJobNum: TEdit;
    btnUploadDocs: TBitBtn;
    gbSales: TGroupBox;
    lbSales: TListBox;
    pnlSales: TPanel;
    btnSalesAdd: TButton;
    btnSalesRemove: TButton;
    gbFinal: TGroupBox;
    lbFinal: TListBox;
    pnlFinal: TPanel;
    btnFinalAdd: TButton;
    btnFinalRemove: TButton;
    gbInstall: TGroupBox;
    lbInstall: TListBox;
    pnlInstall: TPanel;
    btnInstallAdd: TButton;
    btnInstallRemove: TButton;
    gbCustSvc: TGroupBox;
    lbCustSvc: TListBox;
    pnlCustSvc: TPanel;
    btnCustSvcAdd: TButton;
    btnCustSvcRemove: TButton;
    gbDelivery: TGroupBox;
    lbDelivery: TListBox;
    pnlDelivery: TPanel;
    btnDeliveryAdd: TButton;
    btnDeliveryRemove: TButton;
    gbErrors: TGroupBox;
    lbErrors: TListBox;
    pnlErrors: TPanel;
    btnErrors: TButton;
    btnErrorsRemove: TButton;
    gbPreview: TGroupBox;
    imgPreview: TcxImage;
    JvOpenDialog1: TJvOpenDialog;
    StFileOperation1: TStFileOperation;
    dfSales: TStDropFiles;
    dfFinal: TStDropFiles;
    dfInstall: TStDropFiles;
    dfCustSvc: TStDropFiles;
    dfDelivery: TStDropFiles;
    dfErrors: TStDropFiles;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnUploadDocsClick(Sender: TObject);
    procedure btnAddFilesClick(Sender: TObject);
    procedure btnRemoveFilesClick(Sender: TObject);
    procedure OnDropFiles(Sender: TObject; Point: TPoint);
    procedure mitmAboutClick(Sender: TObject);
  private
    { Private declarations }
    procedure CopyToFolder(stSubFolder: String; Files: TListBox);    
  public
    { Public declarations }
    sCaller: ShortString;
  end;

var
  frmUploadJobDocs: TfrmUploadJobDocs;

implementation
uses ufrmAbout, uVersioning;
{$R *.dfm}

procedure TfrmUploadJobDocs.FormCreate(Sender: TObject);
begin
  FormRev := '0.9';
  inherited;

end;

procedure TfrmUploadJobDocs.FormShow(Sender: TObject);
begin
  inherited;
  //

  edtJobNum.SetFocus;
end;

procedure TfrmUploadJobDocs.OnDropFiles(Sender: TObject; Point: TPoint);
var i: Integer;
begin
  inherited;
  if (Sender as TComponent).Name = 'btnSalesAdd' then
    for i := 0 to dfSales.Files.Count - 1 do
      lbSales.AddItem(dfSales.Files[i], nil)
  else if (Sender as TComponent).Name = 'btnFinalAdd' then
    for i := 0 to dfFinal.Files.Count - 1 do
      lbFinal.AddItem(dfFinal.Files[i], nil)
  else if (Sender as TComponent).Name = 'btnInstallAdd' then
    for i := 0 to dfInstall.Files.Count - 1 do
      lbInstall.AddItem(dfInstall.Files[i], nil)
  else if (Sender as TComponent).Name = 'btnCustSvc' then
    for i := 0 to dfInstall.Files.Count - 1 do
      lbCustSvc.AddItem(dfCustSvc.Files[i], nil)
  else if (Sender as TComponent).Name = 'btnDelivery' then
    for i := 0 to dfDelivery.Files.Count - 1 do
      lbDelivery.AddItem(dfDelivery.Files[i], nil)
  else if (Sender as TComponent).Name = 'btnErrors' then
    for i := 0 to dfErrors.Files.Count - 1 do
      lbErrors.AddItem(dfInstall.Files[i], nil)
end;

// add file from button
procedure TfrmUploadJobDocs.btnAddFilesClick(Sender: TObject);
var i: Integer;
begin
  inherited;

  if JvOpenDialog1.Execute then begin
    for I := 0 to JvOpenDialog1.Files.Count - 1 do  begin
      if (Sender as TComponent).Name = 'btnSalesAdd' then
        lbSales.AddItem(JvOpenDialog1.Files[i], nil)
      else if (Sender as TComponent).Name = 'btnFinalAdd' then
        lbFinal.AddItem(JvOpenDialog1.Files[i], nil)
      else if (Sender as TComponent).Name = 'btnInstallAdd' then
        lbInstall.AddItem(JvOpenDialog1.Files[i], nil)
      else if (Sender as TComponent).Name = 'btnCustSvc' then
        lbCustSvc.AddItem(JvOpenDialog1.Files[i], nil)
      else if (Sender as TComponent).Name = 'btnDelivery' then
        lbDelivery.AddItem(JvOpenDialog1.Files[i], nil)
      else if (Sender as TComponent).Name = 'btnErrorsAdd' then
        lbErrors.AddItem(JvOpenDialog1.Files[i], nil)

    end;    // for
    JvOpenDialog1.Files.Clear;
  end;
end;

// delete selected list box items
procedure TfrmUploadJobDocs.btnRemoveFilesClick(Sender: TObject);
begin
  inherited;

  if (Sender as TComponent).Name = 'btnSalesAdd' then
    lbSales.DeleteSelected
  else if (Sender as TComponent).Name = 'btnFinalAdd' then
    lbFinal.DeleteSelected
  else if (Sender as TComponent).Name = 'btnInstallAdd' then
    lbInstall.DeleteSelected
  else if (Sender as TComponent).Name = 'btnCustSvc' then
    lbCustSvc.DeleteSelected
  else if (Sender as TComponent).Name = 'btnDelivery' then
    lbDelivery.DeleteSelected
  else if (Sender as TComponent).Name = 'btnErrorsAdd' then
    lbErrors.DeleteSelected;

  imgPreview.Clear;
end;

// upload the selected documents
procedure TfrmUploadJobDocs.btnUploadDocsClick(Sender: TObject);
var
  intJobNum: Integer;
  stTopFolder, stSubFolder: String;
begin
  inherited;
  if edtJobNum.text <> '' then begin
    if StrToInt(edtJobNum.Text) < 1000 then begin
      messageDlg('Job Number must be greater than 1000', mtError, [mbOK], 0);
      exit;
    end;
    if (lbSales.Count = 0) and (lbFinal.Count = 0) and (lbInstall.Count = 0) and
       (lbCustSvc.Count = 0) and (lbDelivery.Count = 0) then begin
      MessageDlg('No source files specified.', mtError, [mbOK], 0);
      exit;
    end;
    Screen.Cursor:= crHourGlass;
    //intJobNum:= Pos('-', edtJobNum.Text); // Debug
    if Pos('-', edtJobNum.Text) = 0 then
      intJobNum:= StrToInt(edtJobNum.Text)
    else
      intJobNum:= StrToInt(LeftStr(edtJobNum.Text, (Pos('-', edtJobNum.Text)-1)));

    stTopFolder:= ('\\PCTDC1\JobPictures\' + IntToStr((intJobNum div 1000) * 1000));
    if not DirectoryExists(stTopFolder) then
      CreateDir(stTopFolder);
    stTopFolder:= ('\\PCTDC1\JobPictures\' + IntToStr((intJobNum div 1000) * 1000) + '\'
                + edtJobNum.Text + '\');

    if not DirectoryExists(stTopFolder) then
      CreateDir(stTopFolder);

    stSubFolder:= stTopFolder + 'Sales';
    if lbSales.Count > 0 then begin
      ShowStatusMsg('Copying Sales Measure Documents...');
      CopyToFolder(stSubFolder, lbSales);
    end;


    stSubFolder:= stTopFolder + 'Final';
    if lbFinal.Count > 0 then begin
      CopyToFolder(stSubFolder, lbFinal);
      ShowStatusMsg('Copying Final Measure Documents...');
    end;

    stSubFolder:= stTopFolder + 'Install';
    if lbInstall.Count > 0 then begin
      CopyToFolder(stSubFolder, lbInstall);
      ShowStatusMsg('Copying Install Documents...');
    end;

    stSubFolder:= stTopFolder + 'Customer Service';
    if lbCustSvc.Count > 0 then begin
      CopyToFolder(stSubFolder, lbCustSvc);
      ShowStatusMsg('Copying Customer Service Documents...');
    end;

    stSubFolder:= stTopFolder + 'Delivery';
    if lbDelivery.Count > 0 then begin
      CopyToFolder(stSubFolder, lbDelivery);
      ShowStatusMsg('Copying Delivery Documents...');
    end;

    stSubFolder:= stTopFolder + 'Company Errors';
    if lbErrors.Count > 0 then begin
      CopyToFolder(stSubFolder, lbErrors);
      ShowStatusMsg('Copying Company Error Documents...');
    end;

    MessageDlg('Transfer Complete!', mtInformation, [mbOK], 0);
    lbSales.Clear;
    lbFinal.Clear;
    lbInstall.Clear;
    lbCustSvc.Clear;
    lbDelivery.Clear;
    lbErrors.Clear;
    imgPreview.Clear;
    edtJobNum.Clear;
    ShowStatusMsg('');
  end
  else
    MessageDlg('Please enter a job number.', mtError, [mbOK], 0);
  Screen.Cursor:= crArrow;
  edtJobNum.SetFocus;
end;

procedure TfrmUploadJobDocs.CopyToFolder(stSubFolder: String; Files: TListBox);
begin
   CreateDir(stSubFolder);
  with StFileOperation1 do begin
    Destination := stSubFolder;
    Operation   := fopCopy;
    SourceFiles.Clear;
    SourceFiles := Files.Items;
    Execute;
  end;    // with
end;

procedure TfrmUploadJobDocs.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  //
  Action := caFree;
end;


procedure TfrmUploadJobDocs.mitmAboutClick(Sender: TObject);
begin
  inherited;
  // show about box
  frmAbout := TfrmAbout.Create(Self);
  with frmAbout do begin
    frmAbout.lblApplicationName.Caption := 'gmErrorReporting.exe';
    frmabout.lblVersion.Caption := ExtractExeVersion;
    with memAppDescription.Lines do begin
      Clear;
      Add('This application allows tracking of errors related to producing a final product.');
      Add('Analysis of these errors may facilitate expense reductions by curbing errors.');
    end;
    ShowModal;
  end;
  FreeAndNil(frmAbout);
end;

end.
