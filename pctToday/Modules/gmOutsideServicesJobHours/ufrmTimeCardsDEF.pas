unit ufrmTimeCardsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.Win.ADODB, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, cxDBData, cxTextEdit,
  cxCurrencyEdit, cxBlobEdit, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxSpinEdit, cxTimeEdit,
  cxDBEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxMaskEdit, cxCalendar, cxCheckBox, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Menus,
  dxScrollbarAnnotations, JvExExtCtrls, JvExtComponent, JvCaptionPanel;

type
  TfrmTimeCardsDEF = class(TForm)
    datHeader: TADODataSet;
    datDetail: TADODataSet;
    dsHeader: TDataSource;
    dsDetail: TDataSource;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    btnNewStatus: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    cmdChangeLog: TADOCommand;
    qryEmployeeID: TADODataSet;
    Splitter1: TSplitter;
    pnlDetails: TJvCaptionPanel;
    grdDetail: TcxGrid;
    tvDetail: TcxGridDBTableView;
    tvDetailID: TcxGridDBColumn;
    tvDetailHeaderID: TcxGridDBColumn;
    tvDetailJobNum: TcxGridDBColumn;
    tvDetailInstallHours: TcxGridDBColumn;
    tvDetailFixInstallHours: TcxGridDBColumn;
    tvDetailWorkorderHours: TcxGridDBColumn;
    tvDetailDeliveryHours: TcxGridDBColumn;
    tvDetailComments: TcxGridDBColumn;
    lvDetail: TcxGridLevel;
    pnlSubmissions: TJvCaptionPanel;
    grdHeader: TcxGrid;
    tvHeader: TcxGridDBTableView;
    tvHeaderID: TcxGridDBColumn;
    tvHeadersubmittingUser: TcxGridDBColumn;
    tvHeaderInstallerName: TcxGridDBColumn;
    tvHeaderEmployeeID: TcxGridDBColumn;
    tvHeaderDateStartTime: TcxGridDBColumn;
    tvHeaderTotalHours: TcxGridDBColumn;
    lvHeader: TcxGridLevel;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cdsHeaderBeforePost(DataSet: TDataSet);
    procedure datDetailNewRecord(DataSet: TDataSet);
  private
    FSubmittedUser: String;
    FWorkedDate: TDateTime;
    FInstallerName: String;
    function GetEmployeeID(const aInstallerName: String):  integer;
    procedure SetSubmittedUser(const Value: String);
    procedure SetWorkedDate(const Value: TDateTime);
    procedure SetInstallerName(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property SubmittedUser: String read FSubmittedUser write SetSubmittedUser;
    property WorkedDate: TDateTime read FWorkedDate write SetWorkedDate;
    property InstallerName: String read FInstallerName write SetInstallerName;
  end;

var
  frmTimeCardsDEF: TfrmTimeCardsDEF;

implementation

{$R *.dfm}

uses udmJobHours;

procedure TfrmTimeCardsDEF.acCancelExecute(Sender: TObject);
begin
  datHeader.Cancel;
  datDetail.Cancel;
end;

procedure TfrmTimeCardsDEF.acSaveExecute(Sender: TObject);
begin
  if datHeader.State in [dsEdit, dsInsert] then datHeader.Post;
  if datDetail.State in [dsEdit, dsInsert] then datDetail.Post;
end;

procedure TfrmTimeCardsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  if (datHeader.Active) and (datDetail.Active) then
  begin
    acSave.Enabled :=
      (datHeader.State in [dsEdit, dsInsert]) or
      (datDetail.State in [dsEdit, dsInsert]);
  end;
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmTimeCardsDEF.cdsHeaderBeforePost(DataSet: TDataSet);
var
  FEmpID: integer;
begin
  FEmpID := GetEmployeeID(DataSet.FieldByName('InstallerName').AsString);
  if FEmpID <> -1 then
    DataSet.FieldByName('EmployeeID').AsInteger := FEmpID
end;

procedure TfrmTimeCardsDEF.datDetailNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('HeaderID').AsInteger := datHeader.FieldByName('ID').AsInteger;
end;

procedure TfrmTimeCardsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datHeader.State in [dsEdit, dsInsert]) and (datDetail.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datHeader.State in [dsEdit, dsInsert]) then datHeader.Post;
      if (datDetail.State in [dsEdit, dsInsert]) then datDetail.Post;
    end
    else
    begin
      datHeader.Cancel;
      datDetail.Cancel;
    end;
  end;
  datHeader.Close;
//  cmdChangeLog.CommandText :=
//    'DISABLE Trigger [tdmJobHoursHeader] ON [dbo].[_dmJobHoursHeader]; '+
//    'DISABLE Trigger [tdmJobHoursDetail] ON [dbo].[_dmJobHoursDetail];';
//  cmdChangeLog.Execute;
end;

procedure TfrmTimeCardsDEF.FormCreate(Sender: TObject);
begin
//  cmdChangeLog.CommandText :=
//    'ENABLE Trigger [tdmJobHoursHeader] ON [dbo].[_dmJobHoursHeader]; '+
//    'ENABLE Trigger [tdmJobHoursDetail] ON [dbo].[_dmJobHoursDetail];';
//  cmdChangeLog.Execute;
end;

procedure TfrmTimeCardsDEF.FormShow(Sender: TObject);
begin
  datDetail.Close;

  datHeader.Close;
  datHeader.Parameters.ParamByName('SubmittedUser').Value := FSubmittedUser;
  datHeader.Parameters.ParamByName('InstallerName').Value := FInstallerName;
  datHeader.Parameters.ParamByName('WorkedDate').Value := FWorkedDate;
  datHeader.Open;
  if datHeader.RecordCount = 0 then
  begin
    datHeader.Insert;
//    tvHeader.NewItemRow.Visible := True;
  end;
  datDetail.Open;
end;

function TfrmTimeCardsDEF.GetEmployeeID(
  const aInstallerName: String): integer;
begin
  Result := -1;
  qryEmployeeID.Close;
  qryEmployeeID.Parameters.ParamByName('InstallerName').Value := aInstallerName;
  qryEmployeeID.Open;
  if qryEmployeeID.RecordCount = 1 then
  begin
    Result :=  qryEmployeeID.FieldByName('ID').AsInteger;
  end;
  qryEmployeeID.Close;
end;

procedure TfrmTimeCardsDEF.SetInstallerName(const Value: String);
begin
  FInstallerName := Value;
end;

procedure TfrmTimeCardsDEF.SetSubmittedUser(const Value: String);
begin
  FSubmittedUser := Value;
end;

procedure TfrmTimeCardsDEF.SetWorkedDate(const Value: TDateTime);
begin
  FWorkedDate := Value;
end;

end.

