unit ufrmEmployeePoints;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxDBLookupComboBox, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.ToolWin, System.Actions, Vcl.ActnList, Datasnap.DBClient,
  Datasnap.Provider, cxContainer, cxTextEdit, cxDBEdit, Vcl.StdCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxPC, cxMemo, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxBlobEdit, System.UITypes, Vcl.Menus, dxUIAClasses;

type
  TfrmEmployeePoints = class(TForm)
    dsEmpPoints: TDataSource;
    dsEmployee: TDataSource;
    qryEmpPoints: TFDQuery;
    qryEmployee: TFDQuery;
    cdsExpiredPoints: TClientDataSet;
    dspEmpPoints: TDataSetProvider;
    cdsEmpPoints: TClientDataSet;
    dsExpiredPoints: TDataSource;
    pnlPoints: TJvCaptionPanel;
    pnlNotices: TJvCaptionPanel;
    pcPoints: TcxPageControl;
    tsCurrentPoints: TcxTabSheet;
    grdPoints: TcxGrid;
    tvPoints: TcxGridDBTableView;
    tvPointsID: TcxGridDBColumn;
    tvPointsEmployeeID: TcxGridDBColumn;
    tvPointsPointID: TcxGridDBColumn;
    tvPointsIssuedBy: TcxGridDBColumn;
    tvPointsFullName: TcxGridDBColumn;
    tvPointsReason: TcxGridDBColumn;
    tvPointsNotes: TcxGridDBColumn;
    tvPointsIssuedByFullName: TcxGridDBColumn;
    tvPointsIssuedDate: TcxGridDBColumn;
    tvPointsExpireDate: TcxGridDBColumn;
    tvPointsPointValue: TcxGridDBColumn;
    tvPointsLoggedBy: TcxGridDBColumn;
    tvPointsLoggedDate: TcxGridDBColumn;
    lvPoints: TcxGridLevel;
    tsExpiredPoints: TcxTabSheet;
    grdExpiredPoints: TcxGrid;
    tvExpiredPoints: TcxGridDBTableView;
    tvExpiredPointsID: TcxGridDBColumn;
    tvExpiredPointsEmployeeID: TcxGridDBColumn;
    tvExpiredPointsPointID: TcxGridDBColumn;
    tvExpiredPointsIssuedBy: TcxGridDBColumn;
    tvExpiredPointsFullName: TcxGridDBColumn;
    tvExpiredPointsReason: TcxGridDBColumn;
    tvExpiredPointsIssuedByFullName: TcxGridDBColumn;
    tvExpiredPointsIssuedDate: TcxGridDBColumn;
    tvExpiredPointsExpireDate: TcxGridDBColumn;
    tvExpiredPointsPointValue: TcxGridDBColumn;
    tvExpiredPointsLoggedBy: TcxGridDBColumn;
    tvExpiredPointsLoggedDate: TcxGridDBColumn;
    lvExpiredPoints: TcxGridLevel;
    Splitter1: TSplitter;
    pnlToolBar: TPanel;
    Label1: TLabel;
    edtFullName: TcxDBTextEdit;
    qryEmpNotices: TFDQuery;
    dspEmpNotices: TDataSetProvider;
    cdsEmpNotices: TClientDataSet;
    dsEmpNotices: TDataSource;
    pcNotices: TcxPageControl;
    tsCurrentNotices: TcxTabSheet;
    grdNotices: TcxGrid;
    tvNotices: TcxGridDBTableView;
    lvNotices: TcxGridLevel;
    tvNoticesID: TcxGridDBColumn;
    tvNoticesNoticeType: TcxGridDBColumn;
    tvNoticesEmployeeID: TcxGridDBColumn;
    tvNoticesFullName: TcxGridDBColumn;
    tvNoticesIssuedBy: TcxGridDBColumn;
    tvNoticesIssuedByFullName: TcxGridDBColumn;
    tvNoticesIssuedDate: TcxGridDBColumn;
    tvNoticesLoggedBy: TcxGridDBColumn;
    tvNoticesLoggedDate: TcxGridDBColumn;
    tvNoticesNotes: TcxGridDBColumn;
    tvExpiredPointsNotes: TcxGridDBColumn;
    tsWaived: TcxTabSheet;
    qryWaived: TFDQuery;
    dsWaived: TDataSource;
    tvWaived: TcxGridDBTableView;
    lvWaived: TcxGridLevel;
    grdWaived: TcxGrid;
    tvWaivedID: TcxGridDBColumn;
    tvWaivedEmployeeID: TcxGridDBColumn;
    tvWaivedNotes: TcxGridDBColumn;
    tvWaivedWaivedBy: TcxGridDBColumn;
    tvWaivedWaivedDate: TcxGridDBColumn;
    tvWaivedLoggedBy: TcxGridDBColumn;
    tvWaivedLoggedDate: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvPointsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure qryWaivedNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    FEmployeeID: integer;
    FUserID: String;
    procedure GetData;
  public
    { Public declarations }
    property EmployeeID: integer read FEmployeeID write FEmployeeID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmEmployeePoints: TfrmEmployeePoints;

implementation

{$R *.dfm}

uses udmManagerEmployees;

{ TfrmEmployeePoints }

procedure TfrmEmployeePoints.FormShow(Sender: TObject);
begin
  GetData;
  pcPoints.ActivePageIndex := 0;
  pcNotices.ActivePageIndex := 0;
end;

procedure TfrmEmployeePoints.GetData;
begin
  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmployee.Open;

  cdsEmpPoints.Filtered := False;
  cdsEmpPoints.Close;
  qryEmpPoints.ParamByName('EmployeeID').Value := FEmployeeID;
  cdsEmpPoints.Open;

  cdsExpiredPoints.Close;
  cdsExpiredPoints.CloneCursor(cdsEmpPoints,false);
  cdsExpiredPoints.Filter := 'Expired = 1';
  cdsExpiredPoints.Filtered := True;

  cdsEmpPoints.Filter := 'Expired = 0';
  cdsEmpPoints.Filtered := True;

  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmployee.Open;

  cdsEmpNotices.Close;
  qryEmpNotices.ParamByName('EmployeeID').Value := FEmployeeID;
  cdsEmpNotices.Open;

  qryWaived.Close;
  qryWaived.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  qryWaived.Open;
end;

procedure TfrmEmployeePoints.qryWaivedNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmEmployeePoints.tvPointsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
