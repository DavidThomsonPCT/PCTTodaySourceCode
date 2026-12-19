unit ufrmWorkFlowPrint;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxContainer, cxTextEdit,
  Vcl.StdCtrls, dxPSCore, dxPSContainerLnk, cxLabel, cxDBLabel, Vcl.ExtCtrls,
  Vcl.ComCtrls, PCTPrintPreview, dxPScxCommon;

type
  TfrmWorkFlowPrint = class(TForm)
    qryWorkFlows: TFDQuery;
    dsWorkFlows: TDataSource;
    dxComponentPrinter1: TdxComponentPrinter;
    Panel1: TPanel;
    grdWorkFlows: TcxGrid;
    tvWorkFlows: TcxGridDBTableView;
    tvWorkFlowsWorkFlowName: TcxGridDBColumn;
    tvWorkFlowsWorkFlowStepName: TcxGridDBColumn;
    tvWorkFlowsSOPName: TcxGridDBColumn;
    lvWorkFlows: TcxGridLevel;
    tvWorkFlowsWorkFlowStepID: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure FormShow(Sender: TObject);
    procedure tvWorkFlowsWorkFlowNameGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    FWorkFlowID: integer;
    { Private declarations }
  public
    { Public declarations }
    property WorkFlowID: integer read FWorkFlowID write FWorkFlowID;
  end;

var
  frmWorkFlowPrint: TfrmWorkFlowPrint;

implementation

{$R *.dfm}

uses udmWorkFlows;

procedure TfrmWorkFlowPrint.FormShow(Sender: TObject);
var
  sWorkFlowName: String;
  iPos: integer;
begin
  qryWorkFlows.Close;
  qryWorkFlows.ParamByName('WorkFlowID').AsInteger := FWorkFlowID;
  qryWorkFlows.Open();
  tvWorkFlows.DataController.Groups.FullExpand;

  iPos := Pos(':',qryWorkFlows.FieldByName('WorkFlowName').AsString);
  sWorkFlowName := Copy(qryWorkFlows.FieldByName('WorkFlowName').AsString,iPos+1,Length(qryWorkFlows.FieldByName('WorkFlowName').AsString) - iPos);

  dxComponentPrinter1Link1.PrinterPage.PageHeader.CenterTitle.Text := 'WorkFlow: '+sWorkFlowName;
  dxComponentPrinter1.Preview(True, nil);

  qryWorkFlows.Close;

  PostMessage(Handle, WM_CLOSE, 0, 0);
end;

procedure TfrmWorkFlowPrint.tvWorkFlowsWorkFlowNameGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  iPos: integer;
begin
  iPos := Pos(':',AText);
  AText := Copy(AText,iPos+1,Length(AText) - iPos);
end;

end.
