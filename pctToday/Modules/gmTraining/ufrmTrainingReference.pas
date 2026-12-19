unit ufrmTrainingReference;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, dxPSCore, dxPScxCommon, PCTPrintPreview, PCTPrint,
  ToolWin, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxEditorLnks, dxPSTextLnk;

type
  TfrmTrainingReference = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    ToolButton2: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    cxGrid1: TcxGrid;
    gvTrainingRef: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    gvTrainingRefID: TcxGridDBColumn;
    gvTrainingRefMain_Category: TcxGridDBColumn;
    gvTrainingRefSub_Category: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnPost: TToolButton;
    ToolButton4: TToolButton;
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTrainingReference: TfrmTrainingReference;

implementation
uses ufrmTrainingMain, udmTrainingMain;

{$R *.dfm}

procedure TfrmTrainingReference.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmTrainingMain.qryRefForm do begin
    Edit;
    Post;
  end;

end;

procedure TfrmTrainingReference.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;

end;

procedure TfrmTrainingReference.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmTrainingMain.qryRefForm do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Training_Categories  ORDER BY Main_Category, Sub_Category ');
    Open;
  end;
end;

end.
