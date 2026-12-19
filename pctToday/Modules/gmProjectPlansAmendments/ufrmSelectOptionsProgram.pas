unit ufrmSelectOptionsProgram;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, PCTResetGrid,
  Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxCurrencyEdit, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, PCTExpandAll, PCTCollapseAll, dxBarBuiltInMenu,
  cxGridCustomPopupMenu, cxGridPopupMenu;

type
  TfrmSelectOptionsProgram = class(TForm)
    pnlToolBar: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    ToolBar1: TToolBar;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    tvProjects: TcxGridDBTableView;
    lvProjects: TcxGridLevel;
    grdProjects: TcxGrid;
    qryProjects: TFDQuery;
    dsProjects: TDataSource;
    tvProjectsID: TcxGridDBColumn;
    tvProjectsBuilderID: TcxGridDBColumn;
    tvProjectsProjectName: TcxGridDBColumn;
    tvProjectsManagedSelfManaged: TcxGridDBColumn;
    tvProjectsMarketingName: TcxGridDBColumn;
    tvProjectsBuilder: TcxGridDBColumn;
    tvProjectsPCOCount: TcxGridDBColumn;
    tvProjectsPricingCount: TcxGridDBColumn;
    tvProjectsOptionsCount: TcxGridDBColumn;
    tvProjectsProjectOptionsStatus: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    procedure tvProjectsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProjectsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSelectOptionsProgram: TfrmSelectOptionsProgram;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments;

procedure TfrmSelectOptionsProgram.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmSelectOptionsProgram.FormShow(Sender: TObject);
begin
  qryProjects.Close;
  qryProjects.Open();
end;

procedure TfrmSelectOptionsProgram.tvProjectsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmSelectOptionsProgram.tvProjectsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
