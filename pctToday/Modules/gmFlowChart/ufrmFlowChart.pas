unit ufrmFlowChart;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxflchrt, Vcl.StdCtrls, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, dxFlowChartDesigner, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPSdxFCLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPSGraphicLnk, cxClasses,
  System.ImageList, Vcl.ImgList, cxImageList, cxContainer, cxEdit, cxImage,
  dxGDIPlusClasses, uPCTSecureForm, Vcl.ComCtrls, Vcl.ToolWin, Vcl.AppEvnts,
  Vcl.Menus, JvMenus, JvComponentBase, JvSystemPopup, System.Win.registry,
  Winapi.shlobj, System.IOUtils, dxUIAClasses, System.UITypes;


type
  TfrmFlowChart = class(TPCTSecureForm)
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    cxImageList1: TcxImageList;
    JvCaptionPanel1: TJvCaptionPanel;
    dxFlowChart1: TdxFlowChart;
    btnOpen: TButton;
    cxImage1: TcxImage;
    btnPrint: TButton;
    btnNew: TButton;
    cxImage2: TcxImage;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxFlowChartReportLink;
    procedure FormCreate(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure btnOpenClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    procedure RegisterFileType(FileExt: String; FileTypeDescription: String;
      ICONResourceFileFullPath: String;
      ApplicationFullPath: String;
      OnlyForCurrentUser: boolean = true);    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFlowChart: TfrmFlowChart;

implementation

uses uGasBinder;

{$R *.dfm}

procedure TfrmFlowChart.btnNewClick(Sender: TObject);
begin
  inherited;
  dxFlowChart1.Clear;

  if ShowFlowChartEditor(dxFlowChart1, 'ExpressFlowChart Editor') then
  begin
    if SaveDialog1.Execute() then
    begin
      dxFlowChart1.SaveToFile(SaveDialog1.Filename);
    end;
  end;
end;

procedure TfrmFlowChart.btnOpenClick(Sender: TObject);
begin
  inherited;
  if OpenDialog1.Execute() then
  begin
    dxFlowChart1.LoadFromFile(OpenDialog1.Filename);
    if ShowFlowChartEditor(dxFlowChart1, 'ExpressFlowChart Editor') then dxFlowChart1.SaveToFile(OpenDialog1.Filename);
  end;
end;

procedure TfrmFlowChart.btnPrintClick(Sender: TObject);
begin
  inherited;
  if OpenDialog1.Execute() then
  begin
    dxFlowChart1.LoadFromFile(OpenDialog1.Filename);
    dxComponentPrinter1.Print(True,nil,nil);
  end;
end;

procedure TfrmFlowChart.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;
  RegisterFileType(
    'flc',
    'Pisio',
    'C:\pctToday\modules\gmFlowChart.exe',
    'C:\pctToday\modules\gmFlowChart.exe',
    true);
end;

procedure TfrmFlowChart.FormShow(Sender: TObject);
var
  flcFilename: string;
begin
  inherited;
  if gasBinder.UserID = 'JakeS' then
  begin
    cxImage1.Visible := True;
    cxImage2.Visible := False;
  end;

  if Length(ParamStr(3)) <> 0 then
  begin
    flcFilename := ParamStr(3);
    dxFlowChart1.LoadFromFile(flcFilename);
    if ShowFlowChartEditor(dxFlowChart1, 'ExpressFlowChart Editor') then
    begin
      if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveDialog1.FileName := flcFilename;
      if SaveDialog1.Execute() then
      begin
        dxFlowChart1.SaveToFile(SaveDialog1.FileName);
      end;
    end;
  end;
end;

procedure TfrmFlowChart.RegisterFileType(FileExt, FileTypeDescription,
  ICONResourceFileFullPath, ApplicationFullPath: String;
  OnlyForCurrentUser: boolean);
var
  R: TRegistry;
begin
  R := TRegistry.Create;
  try
    if OnlyForCurrentUser then
      R.RootKey := HKEY_CURRENT_USER
    else
      R.RootKey := HKEY_LOCAL_MACHINE;

    // The following code doesn’t raise exceptions if the
    // registry key cannot be created or opened for sake of
    // simplicity. Your production code should check all the IFs

    if R.OpenKey('\Software\Classes\.' + FileExt, true) then
    begin
      R.WriteString('', FileExt + 'File');
      if R.OpenKey('\Software\Classes\' + FileExt + 'File', true) then
      begin
        R.WriteString('', FileTypeDescription);
        if R.OpenKey('\Software\Classes\' + FileExt + 'File\DefaultIcon', true) then
        begin
          R.WriteString('', ICONResourceFileFullPath);
          if R.OpenKey('\Software\Classes\' + FileExt + 'File\shell\open\command', true) then
            R.WriteString('', ApplicationFullPath + ' "key=pctToday" "user='+gasBinder.UserID+'" "%1"');
        end;
      end;
    end;
  finally
    R.Free;
  end;
  SHChangeNotify(SHCNE_ASSOCCHANGED, SHCNF_IDLIST, 0, 0);
end;

end.



