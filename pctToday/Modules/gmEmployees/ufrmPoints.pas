unit ufrmPoints;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls,
  PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, cxCurrencyEdit,
  cxTextEdit, cxCalendar, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmPoints = class(TForm)
    pnlToolBar: TPanel;
    tvPoints: TcxGridDBTableView;
    lvPoints: TcxGridLevel;
    grdPoints: TcxGrid;
    dsPoints: TDataSource;
    tvPointsID: TcxGridDBColumn;
    tvPointsReason: TcxGridDBColumn;
    tvPointsPointValue: TcxGridDBColumn;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnNewEmployee: TToolButton;
    tvPointsExpireDate: TcxGridDBColumn;
    qryPoints: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure tvPointsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPointsDblClick(Sender: TObject);
    procedure btnNewEmployeeClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPoints: TfrmPoints;

implementation

{$R *.dfm}

uses udmEmployees, ufrmPointsDEF;

procedure TfrmPoints.btnNewEmployeeClick(Sender: TObject);
var
  frmPointsDEF : TfrmPointsDEF;
begin
  Screen.Cursor := crHourGlass;
  frmPointsDEF := TfrmPointsDEF.Create(self);
  try
    frmPointsDEF.ID := 0;
    frmPointsDEF.ShowModal;
  finally
    frmPointsDEF.Release;
  end;
  qryPoints.Close;
  qryPoints.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmPoints.FormShow(Sender: TObject);
begin
  qryPoints.close;
  qryPoints.Open;
end;

procedure TfrmPoints.tvPointsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmPointsDEF : TfrmPointsDEF;
begin
  Screen.Cursor := crHourGlass;
  iRecordID := tvPoints.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvPoints.DataController.GetValue(iRecordID, tvPointsID.Index));

  frmPointsDEF := TfrmPointsDEF.Create(self);
  try
    frmPointsDEF.ID := StrToIntDef(sID,0);
    frmPointsDEF.ShowModal;
  finally
    frmPointsDEF.Release;
  end;
  qryPoints.Close;
  qryPoints.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmPoints.tvPointsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
