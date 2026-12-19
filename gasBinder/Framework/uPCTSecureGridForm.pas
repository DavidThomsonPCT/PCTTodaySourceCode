(******************************************************************************
* upctSecureGridForm: gasBinder enabled TForm.
* a pctsecure form w default grid / toolbar
* 6/28/05: Created by Dennis Dean 1998..2009
* NOTES:
*
******************************************************************************)
unit uPCTSecureGridForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ImgList, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, cxStyles, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon, cxClasses,
  cxGridLevel, cxControls, cxGrid, cxGridCustomTableView, cxGridCustomPopupMenu,
  cxGridPopupMenu, dxSkinsCore, dxSkinscxPCPainter, ExtCtrls,
  cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.ImageList, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPSPrVwAdv, dxPSPrVwRibbon, dxBarBuiltInMenu, Vcl.AppEvnts;

type
  TPCTSecureGridForm = class(TPCTSecureForm)
    imgLstButtonGlyphs: TImageList;
    tlbrButtons: TToolBar;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    Separator1: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    Separator2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    GridLevel1: TcxGridLevel;
    cxGrid: TcxGrid;
    PCTSecurePrinter: TdxComponentPrinter;
    PCTSecurePrinterLink1: TdxGridReportLink;
    PCTSecureGridPopUp: TcxGridPopupMenu;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  PCTSecureGridForm: TPCTSecureGridForm;

implementation

uses uGridOperations;

{$R *.dfm}

procedure TPCTSecureGridForm.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  FormRev := '0.9';
  inherited;
  if btnReset.StoredLocation = soRegistry then
    for I := 0 to cxGrid.ViewCount - 1 do
      SaveGridToRegistry(TcxCustomGridTableView(cxGrid.Views[I]));
end;

end.
