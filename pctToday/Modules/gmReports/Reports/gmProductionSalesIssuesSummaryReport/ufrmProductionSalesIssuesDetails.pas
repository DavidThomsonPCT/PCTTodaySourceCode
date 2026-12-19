unit ufrmProductionSalesIssuesDetails;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxTextEdit, cxDBEdit, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLabel, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, dxBarBuiltInMenu, cxGridCustomPopupMenu,
  cxGridPopupMenu;

type
  TfrmProductionSalesIssuesDetails = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    qryDetail: TFDQuery;
    dsDetails: TDataSource;
    edtJobNum: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtContractor: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtProjectName: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtJob_Name: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edtPlan: TcxDBTextEdit;
    tvIssues: TcxGridDBTableView;
    lvIssues: TcxGridLevel;
    grdIssues: TcxGrid;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvIssuesJobID: TcxGridDBColumn;
    tvIssuesJobNum: TcxGridDBColumn;
    tvIssuesPart: TcxGridDBColumn;
    tvIssuesBuilder: TcxGridDBColumn;
    tvIssuesProjectID: TcxGridDBColumn;
    tvIssuesProjectName: TcxGridDBColumn;
    tvIssuesPlan: TcxGridDBColumn;
    tvIssuesElevation: TcxGridDBColumn;
    tvIssuesArchitecturalLayout: TcxGridDBColumn;
    tvIssuesGarageLocation: TcxGridDBColumn;
    tvIssuesBuildingNumber: TcxGridDBColumn;
    tvIssuespd_Release: TcxGridDBColumn;
    tvIssuespd_BuildSequence: TcxGridDBColumn;
    tvIssuespd_pctPM: TcxGridDBColumn;
    tvIssuesID: TcxGridDBColumn;
    tvIssuesIssueType: TcxGridDBColumn;
    tvIssuesIssueCategory: TcxGridDBColumn;
    tvIssuesDescription: TcxGridDBColumn;
    tvIssuesSolution: TcxGridDBColumn;
    tvIssuesIssueLoggedInDate: TcxGridDBColumn;
    tvIssuesIssueLoggedInBy: TcxGridDBColumn;
    tvIssuesSolutionLoggedInDate: TcxGridDBColumn;
    tvIssuesSolutionLoggedInBy: TcxGridDBColumn;
    tvIssuesRoomNum: TcxGridDBColumn;
    tvIssuesRoomName: TcxGridDBColumn;
    tvIssuesTaskName: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvIssuesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvIssuesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FJobNum: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobNum: integer read FJobNum write FJobNum;
  end;

var
  frmProductionSalesIssuesDetails: TfrmProductionSalesIssuesDetails;

implementation

{$R *.dfm}

uses udmProductionSalesIssuesSummaryReport;

procedure TfrmProductionSalesIssuesDetails.FormShow(Sender: TObject);
begin
  qryDetail.Close;
  qryDetail.ParamByName('JobNum').AsInteger := FJobNum;
  qryDetail.Open();

  tvIssues.DataController.Groups.FullExpand;
end;

procedure TfrmProductionSalesIssuesDetails.tvIssuesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmProductionSalesIssuesDetails.tvIssuesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
