unit ufrmPCTPMList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, Datasnap.DBClient, Datasnap.Provider, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, cxTextEdit, cxCurrencyEdit, cxImageComboBox, Vcl.StdCtrls,
  System.UITypes, cxCheckBox, dxUIAClasses;

type
  TfrmPCTPMList = class(TForm)
    ToolBar1: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    tvProjectUsers: TcxGridDBTableView;
    lvProjectUsers: TcxGridLevel;
    grdProjectUsers: TcxGrid;
    qryProjectUsers: TADODataSet;
    dsProjectUsers: TDataSource;
    dspProjectUsers: TDataSetProvider;
    cdsProjectUsers: TClientDataSet;
    tvProjectUsersUserID: TcxGridDBColumn;
    tvProjectUsersEmployeeID: TcxGridDBColumn;
    tvProjectUsersFirstName: TcxGridDBColumn;
    tvProjectUsersFullName: TcxGridDBColumn;
    tvProjectUsersDepartment: TcxGridDBColumn;
    tvProjectUsersJobTitle: TcxGridDBColumn;
    tvProjectUsersAllowPCTPM: TcxGridDBColumn;
    tvProjectUsersEmployeeStatus: TcxGridDBColumn;
    tvProjectUsersBidandMerchPM: TcxGridDBColumn;
    updUsers: TADOCommand;
    tvProjectUsersOrderProcessingPM: TcxGridDBColumn;
    tvProjectUsersPCTDesigner: TcxGridDBColumn;
    cdsProjectUsersBidandMerchPM: TBooleanField;
    cdsProjectUsersOrderProcessingPM: TBooleanField;
    cdsProjectUsersPCTDesigner: TBooleanField;
    cdsProjectUsersEmployeeStatus: TStringField;
    cdsProjectUserscBidandMerchPM: TBooleanField;
    cdsProjectUserscOrderProcessingPM: TBooleanField;
    cdsProjectUserscPCTDesigner: TBooleanField;
    cdsProjectUsersUserID: TStringField;
    cdsProjectUsersEmployeeID: TIntegerField;
    cdsProjectUsersFirstName: TStringField;
    cdsProjectUsersFullName: TStringField;
    cdsProjectUsersDepartment: TStringField;
    cdsProjectUsersJobTitle: TStringField;
    cdsProjectUsersPreferredName: TStringField;
    procedure FormShow(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsProjectUsersAfterPost(DataSet: TDataSet);
    procedure acNewExecute(Sender: TObject);
    procedure tvProjectUsersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
    FChanged: boolean;
    procedure GetPCTPM;
    procedure SavePCTPM;
  public
    { Public declarations }
  end;

var
  frmPCTPMList: TfrmPCTPMList;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmAssignedEmployee;

procedure TfrmPCTPMList.acCancelExecute(Sender: TObject);
begin
  GetPCTPM;
end;

procedure TfrmPCTPMList.acNewExecute(Sender: TObject);
var
  frmAssignedEmployee: TfrmAssignedEmployee;
begin
  frmAssignedEmployee := TfrmAssignedEmployee.Create(Self);
  try
    frmAssignedEmployee.DepartmentID := 11;
    frmAssignedEmployee.ShowModal;
  finally
    frmAssignedEmployee.Release;
  end;
  Screen.Cursor := crDefault;
  GetPCTPM;
end;

procedure TfrmPCTPMList.acSaveExecute(Sender: TObject);
begin
  if cdsProjectUsers.State in [dsEdit, dsInsert] then cdsProjectUsers.Post;
  SavePCTPM;
  GetPCTPM;
end;

procedure TfrmPCTPMList.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    cdsProjectUsers.Active and ((cdsProjectUsers.State in [dsEdit, dsInsert]) or (FChanged));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPCTPMList.cdsProjectUsersAfterPost(DataSet: TDataSet);
begin
  FChanged := True;
end;

procedure TfrmPCTPMList.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsProjectUsers.State in [dsEdit, dsInsert] then cdsProjectUsers.Post;
  if FChanged then
  begin
    if (MessageDlg('Save Change?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SavePCTPM;
    end;
  end;
end;

procedure TfrmPCTPMList.FormShow(Sender: TObject);
begin
  tvProjectUsers.DataController.Filter.BeginUpdate;
  try
    tvProjectUsers.DataController.Filter.Root.Clear;
    tvProjectUsers.DataController.Filter.Root.AddItem
          (tvProjectUsersEmployeeStatus, foEqual, 'Active','Active');
  finally
    tvProjectUsers.DataController.Filter.Active := True;
    tvProjectUsers.DataController.Filter.EndUpdate;
  end;

  GetPCTPM;
end;

procedure TfrmPCTPMList.GetPCTPM;
begin
  cdsProjectUsers.Close;
  cdsProjectUsers.Open;
  cdsProjectUsers.DisableControls;
  cdsProjectUsers.First;
  while not cdsProjectUsers.eof do
  begin
    cdsProjectUsers.Edit;
    cdsProjectUsers.FieldByName('cBidandMerchPM').AsBoolean := cdsProjectUsers.FieldByName('BidandMerchPM').AsBoolean;
    cdsProjectUsers.FieldByName('cOrderProcessingPM').AsBoolean := cdsProjectUsers.FieldByName('OrderProcessingPM').AsBoolean;
    cdsProjectUsers.FieldByName('cPCTDesigner').AsBoolean := cdsProjectUsers.FieldByName('PCTDesigner').AsBoolean;
    cdsProjectUsers.Post;
    cdsProjectUsers.Next;
  end;
  cdsProjectUsers.First;
  cdsProjectUsers.EnableControls;
  FChanged := False;
end;

procedure TfrmPCTPMList.SavePCTPM;
begin
  Screen.Cursor := crSQLWait;
  cdsProjectUsers.DisableControls;
  cdsProjectUsers.First;
  while not cdsProjectUsers.eof do
  begin
    updUsers.Parameters.ParamByName('UserID').Value := cdsProjectUsers.FieldByName('UserID').AsString;
    updUsers.Parameters.ParamByName('ProductionBidandMerch').Value := cdsProjectUsers.FieldByName('cBidandMerchPM').AsBoolean;
    updUsers.Parameters.ParamByName('ProductionOP').Value := cdsProjectUsers.FieldByName('cOrderProcessingPM').AsBoolean;
    updUsers.Parameters.ParamByName('ProductionDES').Value := cdsProjectUsers.FieldByName('cPCTDesigner').AsBoolean;
    updUsers.Parameters.ParamByName('DisplayName').Value := cdsProjectUsers.FieldByName('PreferredName').AsString;
    updUsers.Parameters.ParamByName('EmployeeID').Value := cdsProjectUsers.FieldByName('EmployeeID').Asinteger;
    updUsers.Execute;
    cdsProjectUsers.Next;
  end;
  cdsProjectUsers.EnableControls;
  Screen.Cursor := crDefault;
end;

procedure TfrmPCTPMList.tvProjectUsersEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvProjectUsersFullName) or
      (AItem = tvProjectUsersEmployeeID) or
       (AItem = tvProjectUsersUserID) then
  AAllow := False;;
end;

end.
