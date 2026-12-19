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
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnNew: TToolButton;
    edtFullName: TcxDBTextEdit;
    Panel1: TPanel;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    btnNewNotice: TToolButton;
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
    pmDeleteNotice: TPopupMenu;
    Delete1: TMenuItem;
    cmdDeleteNotice: TFDCommand;
    pmDeletePoints: TPopupMenu;
    MenuItem1: TMenuItem;
    cmdDeletePoints: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure tvPointsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPointsDblClick(Sender: TObject);
    procedure tvExpiredPointsDblClick(Sender: TObject);
    procedure tvNoticesDblClick(Sender: TObject);
    procedure btnNewNoticeClick(Sender: TObject);
    procedure qryWaivedNewRecord(DataSet: TDataSet);
    procedure btnNewClick(Sender: TObject);
    procedure tvWaivedDblClick(Sender: TObject);
    procedure Delete1Click(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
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

uses udmEmployees, ufrmEmployeePointsDEF, ufrmEmployeeNoticesDEF, ufrmEmployeeWaivedDEF;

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

procedure TfrmEmployeePoints.MenuItem1Click(Sender: TObject);
var
  iRecordID, iID : integer;
begin
  inherited;
  if tvPoints.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;

  iRecordID := tvPoints.Controller.SelectedRecords[0].RecordIndex;
  iID := StrToIntDef(VarToStr(tvPoints.DataController.GetValue(iRecordID, tvPointsID.Index)),-1);
  if (MessageDlg('Delete Record.'+#13+#10+'Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdDeletePoints.ParamByName('ID').AsInteger := iID;
    cmdDeletePoints.Execute();
    cdsEmpPoints.Close;
    qryEmpPoints.ParamByName('EmployeeID').Value := FEmployeeID;
    cdsEmpPoints.Open;
  end;
end;

procedure TfrmEmployeePoints.btnNewNoticeClick(Sender: TObject);
var
  frmEmployeeNoticesDEF: TfrmEmployeeNoticesDEF;
begin
  Screen.Cursor := crHourGlass;
  frmEmployeeNoticesDEF := TfrmEmployeeNoticesDEF.Create(self);
  try
    frmEmployeeNoticesDEF.ID := 0;
    frmEmployeeNoticesDEF.EmployeeID := FEmployeeID;
    frmEmployeeNoticesDEF.UserID := FUserID;
    frmEmployeeNoticesDEF.ShowModal;
  finally
    frmEmployeeNoticesDEF.Release;
    GetData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmEmployeePoints.Delete1Click(Sender: TObject);
var
  iRecordID, iID : integer;
begin
  inherited;
  if tvNotices.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;

  iRecordID := tvNotices.Controller.SelectedRecords[0].RecordIndex;
  iID := StrToIntDef(VarToStr(tvNotices.DataController.GetValue(iRecordID, tvNoticesID.Index)),-1);
  if (MessageDlg('Delete Record.'+#13+#10+'Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdDeleteNotice.ParamByName('ID').AsInteger := iID;
    cmdDeleteNotice.Execute();
    cdsEmpNotices.Close;
    qryEmpNotices.ParamByName('EmployeeID').Value := FEmployeeID;
    cdsEmpNotices.Open;
  end;
end;

procedure TfrmEmployeePoints.btnNewClick(Sender: TObject);
var
  frmEmployeePointsDEF: TfrmEmployeePointsDEF;
  frmEmployeePointsWaived: TfrmEmployeeWaivedDEF;
begin
  Screen.Cursor := crHourGlass;

  case pcPoints.ActivePageIndex of
    0:
    begin
      frmEmployeePointsDEF := TfrmEmployeePointsDEF.Create(self);
      try
        frmEmployeePointsDEF.ID := 0;
        frmEmployeePointsDEF.EmployeeID := FEmployeeID;
        frmEmployeePointsDEF.UserID := FUserID;
        frmEmployeePointsDEF.ShowModal;
      finally
        frmEmployeePointsDEF.Release;
      end;
    end;
    2:
    begin
      frmEmployeeWaivedDEF := TfrmEmployeeWaivedDEF.Create(self);
      try
        frmEmployeeWaivedDEF.ID := 0;
        frmEmployeeWaivedDEF.EmployeeID := FEmployeeID;
        frmEmployeeWaivedDEF.UserID := FUserID;
        frmEmployeeWaivedDEF.ShowModal;
      finally
        frmEmployeeWaivedDEF.Release;
      end;
    end;
  end;
  GetData;
  Screen.Cursor := crDefault;
end;

procedure TfrmEmployeePoints.qryWaivedNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmEmployeePoints.tvExpiredPointsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID, sEmployeeID: String;
  frmEmployeePointsDEF: TfrmEmployeePointsDEF;
begin
  if tvExpiredPoints.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvExpiredPoints.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvExpiredPoints.DataController.GetValue(iRecordID, tvExpiredPointsID.Index));
  sEmployeeID := VarToStr(tvExpiredPoints.DataController.GetValue(iRecordID, tvExpiredPointsEmployeeID.Index));

  frmEmployeePointsDEF := TfrmEmployeePointsDEF.Create(self);
  try
    frmEmployeePointsDEF.EmployeeID := StrToIntDef(sEmployeeID,0);
    frmEmployeePointsDEF.ID := StrToIntDef(sID,0);
    frmEmployeePointsDEF.UserID := FUserID;
    frmEmployeePointsDEF.ShowModal;
  finally
    frmEmployeePointsDEF.Release;
  end;
  GetData;
  Screen.Cursor := crDefault;
end;

procedure TfrmEmployeePoints.tvNoticesDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID, sEmployeeID: String;
  frmEmployeeNoticesDEF: TfrmEmployeeNoticesDEF;
begin
  if tvNotices.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvNotices.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvNotices.DataController.GetValue(iRecordID, tvNoticesID.Index));
  sEmployeeID := VarToStr(tvNotices.DataController.GetValue(iRecordID, tvNoticesEmployeeID.Index));

  frmEmployeeNoticesDEF := TfrmEmployeeNoticesDEF.Create(self);
  try
    frmEmployeeNoticesDEF.EmployeeID := StrToIntDef(sEmployeeID,0);
    frmEmployeeNoticesDEF.ID := StrToIntDef(sID,0);
    frmEmployeeNoticesDEF.UserID := FUserID;
    frmEmployeeNoticesDEF.ShowModal;
  finally
    frmEmployeeNoticesDEF.Release;
  end;
  GetData;
  Screen.Cursor := crDefault;
end;

procedure TfrmEmployeePoints.tvPointsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID, sEmployeeID: String;
  frmEmployeePointsDEF: TfrmEmployeePointsDEF;
begin
  if tvPoints.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvPoints.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvPoints.DataController.GetValue(iRecordID, tvPointsID.Index));
  sEmployeeID := VarToStr(tvPoints.DataController.GetValue(iRecordID, tvPointsEmployeeID.Index));

  frmEmployeePointsDEF := TfrmEmployeePointsDEF.Create(self);
  try
    frmEmployeePointsDEF.EmployeeID := StrToIntDef(sEmployeeID,0);
    frmEmployeePointsDEF.ID := StrToIntDef(sID,0);
    frmEmployeePointsDEF.UserID := FUserID;
    frmEmployeePointsDEF.ShowModal;
  finally
    frmEmployeePointsDEF.Release;
  end;
  GetData;
  Screen.Cursor := crDefault;
end;

procedure TfrmEmployeePoints.tvPointsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmEmployeePoints.tvWaivedDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID, sEmployeeID: String;
  frmEmployeeWaivedDEF: TfrmEmployeeWaivedDEF;
begin
  if tvWaived.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvWaived.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvWaived.DataController.GetValue(iRecordID, tvWaivedID.Index));
  sEmployeeID := VarToStr(tvWaived.DataController.GetValue(iRecordID, tvWaivedEmployeeID.Index));

  frmEmployeeWaivedDEF := TfrmEmployeeWaivedDEF.Create(self);
  try
    frmEmployeeWaivedDEF.EmployeeID := StrToIntDef(sEmployeeID,0);
    frmEmployeeWaivedDEF.ID := StrToIntDef(sID,0);
    frmEmployeeWaivedDEF.UserID := FUserID;
    frmEmployeeWaivedDEF.ShowModal;
  finally
    frmEmployeeWaivedDEF.Release;
  end;
  GetData;
  Screen.Cursor := crDefault;
end;

end.
