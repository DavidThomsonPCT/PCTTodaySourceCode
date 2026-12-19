unit ufrmSalesIssuesByProject;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  Vcl.ComCtrls, Vcl.ToolWin, cxCurrencyEdit, cxTextEdit, Data.Win.ADODB,
  PCTResetGrid, PCTRefreshButton, Vcl.ExtCtrls, cxCalendar, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmSalesIssuesByProject = class(TForm)
    tvIssues: TcxGridDBTableView;
    lvIssues: TcxGridLevel;
    grdIssues: TcxGrid;
    dsIssues: TDataSource;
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
    tvIssuesID: TcxGridDBColumn;
    tvIssuesIssueType: TcxGridDBColumn;
    tvIssuesIssueCategory: TcxGridDBColumn;
    tvIssuesDescription: TcxGridDBColumn;
    tvIssuesSolution: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    tvIssuespd_pctPM: TcxGridDBColumn;
    tvIssuesIssueLoggedInDate: TcxGridDBColumn;
    tvIssuesIssueLoggedInBy: TcxGridDBColumn;
    tvIssuesSolutionLoggedInDate: TcxGridDBColumn;
    tvIssuesRoomNum: TcxGridDBColumn;
    tvIssuesRoomName: TcxGridDBColumn;
    tvIssuesSolutionLoggedInBy: TcxGridDBColumn;
    tvIssuesTaskName: TcxGridDBColumn;
    qryIssues: TFDQuery;
    procedure FormShow(Sender: TObject);
  private
    FProjectID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmSalesIssuesByProject: TfrmSalesIssuesByProject;

implementation

{$R *.dfm}

uses udmSalesIssuesByProject;

procedure TfrmSalesIssuesByProject.FormShow(Sender: TObject);
begin
  qryIssues.Close;
  qryIssues.ParamByName('ProjectID').AsInteger := FProjectID;
  qryIssues.Open;

  btnExpandAll.Click;
end;

end.
