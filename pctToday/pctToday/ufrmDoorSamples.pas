unit ufrmDoorSamples;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, ToolWin,
  cxTextEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmDoorSamples = class(TForm)
    ToolBar1: TToolBar;
    gvDoorSamples: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvDoorSamplesID: TcxGridDBColumn;
    gvDoorSamplesCAID: TcxGridDBColumn;
    gvDoorSamplesMaterial: TcxGridDBColumn;
    gvDoorSamplesDoorStyle: TcxGridDBColumn;
    gvDoorSamplesQuantity: TcxGridDBColumn;
    gvDoorSamplesApprox_LF: TcxGridDBColumn;
    gvDoorSamplesFinish_Color: TcxGridDBColumn;
    gvDoorSamplesSampleDoor_Comments: TcxGridDBColumn;
    qryDoorSamples: TFDQuery;
    dsDoorSamples: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure gvDoorSamplesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDoorSamples: TfrmDoorSamples;

implementation

uses udmSalesDashboard, uGasBinder;

{$R *.dfm}

procedure TfrmDoorSamples.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;
  qryDoorSamples.Close;
  qryDoorSamples.Open();
end;

procedure TfrmDoorSamples.gvDoorSamplesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
