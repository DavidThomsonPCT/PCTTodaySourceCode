unit ufrmDosDontsViewer;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics,
  dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxX509Certificate, dxPDFCore, dxPDFBase, dxPDFText, dxPDFRecognizedObject,
  dxPDFForm, dxPDFFormData, dxPDFDocument, dxPrintUtils, dxBarBuiltInMenu,
  dxCustomPreview, dxPDFDocumentViewer, dxPDFViewer, dxCore, dxRibbonSkins,
  dxRibbonCustomizationForm, dxPDFViewerActions, dxBar, dxPrinting, cxClasses,
  dxRibbon, System.Actions, Vcl.ActnList, dxActions, System.ImageList,
  Vcl.ImgList, cxImageList;

type
  TfrmDosDontsViewer = class(TForm)
    Panel1: TPanel;
    btnClose: TButton;
    dxPDFViewer1: TdxPDFViewer;
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FPDF: String;
    { Private declarations }
  public
    { Public declarations }
    property PDF: String read FPDF write FPDF;
  end;

var
  frmDosDontsViewer: TfrmDosDontsViewer;

implementation

{$R *.dfm}

procedure TfrmDosDontsViewer.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmDosDontsViewer.FormShow(Sender: TObject);
begin
  dxPDFViewer1.LoadFromFile(FPDF);
end;

end.
