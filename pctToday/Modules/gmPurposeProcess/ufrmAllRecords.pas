unit ufrmAllRecords;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ExtCtrls, cxCurrencyEdit,
  cxTextEdit, cxRichEdit, cxCalendar, cxHyperLinkEdit, PCTExpandAll,
  PCTCollapseAll, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls, Vcl.ToolWin;

type
  TfrmAllRecords = class(TForm)
    pnlToolBar: TPanel;
    tvAll: TcxGridDBTableView;
    lvAll: TcxGridLevel;
    grdAll: TcxGrid;
    qryAll: TFDQuery;
    dsAll: TDataSource;
    tvAllID: TcxGridDBColumn;
    tvAllAppID: TcxGridDBColumn;
    tvAllFormID: TcxGridDBColumn;
    tvAllPurpose: TcxGridDBColumn;
    tvAllProcess: TcxGridDBColumn;
    tvAllCreatedBy: TcxGridDBColumn;
    tvAllCreatedDate: TcxGridDBColumn;
    tvAllReviewedBy: TcxGridDBColumn;
    tvAllReviewedDate: TcxGridDBColumn;
    tvAllLinkToDocs: TcxGridDBColumn;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAllRecords: TfrmAllRecords;

implementation

{$R *.dfm}

uses udmPurposeProcess;

procedure TfrmAllRecords.FormShow(Sender: TObject);
begin
  qryAll.Close;
  qryAll.Open;
end;

end.
