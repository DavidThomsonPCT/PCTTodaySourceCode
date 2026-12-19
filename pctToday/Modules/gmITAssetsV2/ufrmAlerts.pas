unit ufrmAlerts;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  System.ImageList, Vcl.ImgList, cxImageList, cxGraphics, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxDBLookupComboBox, cxMaskEdit,
  cxImageComboBox, cxTextEdit, Vcl.Menus, Vcl.StdCtrls, System.UITypes;

type
  TfrmAlerts = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    cxImageList: TcxImageList;
    pnlAlerts: TJvCaptionPanel;
    datUserText: TFDQuery;
    qryCarriers: TFDQuery;
    dsUserText: TDataSource;
    dsCarriers: TDataSource;
    tvAlerts: TcxGridDBTableView;
    lvAlerts: TcxGridLevel;
    grdAlerts: TcxGrid;
    tvAlertsUserID: TcxGridDBColumn;
    tvAlertsTextNumber: TcxGridDBColumn;
    tvAlertsMobileCarrier: TcxGridDBColumn;
    tvAlertsAlertMe: TcxGridDBColumn;
    qryUsers: TFDQuery;
    dsUsers: TDataSource;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Carriers1: TMenuItem;
    btnTestAlert: TButton;
    qryAlertList: TFDQuery;
    cmdSendTextAlert: TFDCommand;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure Carriers1Click(Sender: TObject);
    procedure btnTestAlertClick(Sender: TObject);
    procedure datUserTextBeforePost(DataSet: TDataSet);
  private
    FUserID: String;
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmAlerts: TfrmAlerts;

implementation

{$R *.dfm}

uses udmAssets, ufrmMobileCarriers;

procedure TfrmAlerts.acCancelExecute(Sender: TObject);
begin
  datUserText.Cancel;
end;

procedure TfrmAlerts.acNewExecute(Sender: TObject);
begin
  if datUserText.State in [dsEdit, dsInsert] then datUserText.Post;
  datUserText.Insert;
end;

procedure TfrmAlerts.acSaveExecute(Sender: TObject);
begin
  if (datUserText.State in [dsEdit, dsInsert]) then datUserText.Post;
end;

procedure TfrmAlerts.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datUserText.Active and (datUserText.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmAlerts.btnTestAlertClick(Sender: TObject);
begin
  if datUserText.State in [dsEdit, dsInsert] then datUserText.Post;

  qryAlertList.Close;
  qryAlertList.ParamByName('SentBy').AsString := FUserID;
  qryAlertList.ParamByName('AlertSubject').AsString := 'Test Alert';
  qryAlertList.ParamByName('AlertBody').AsString := 'Testing Something Crashed Alerts';
  qryAlertList.Open;
  if (qryAlertList.RecordCount  = 1) and (Length(qryAlertList.FieldByName('AlertList').AsString) > 0) then
  begin
    if (MessageDlg('Send alerts to:'+CHR(10)+qryAlertList.FieldByName('AlertList').AsString+CHR(10), mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      cmdSendTextAlert.ParamByName('SentBy').AsString := FUserID;
      cmdSendTextAlert.ParamByName('AlertSubject').AsString := 'Test Alert';
      cmdSendTextAlert.ParamByName('AlertBody').AsString := 'Testing Something Crashed Alerts';
      cmdSendTextAlert.Execute();
    end;
  end
  else
  begin
    MessageDlg('No one to Send Alerts too.', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmAlerts.Carriers1Click(Sender: TObject);
var
  frmMobileCarriers: TfrmMobileCarriers;
begin
  frmMobileCarriers := TfrmMobileCarriers.Create(Self);
  try
    frmMobileCarriers.ShowModal;
  finally
    frmMobileCarriers.Release;
  end;
end;

procedure TfrmAlerts.datUserTextBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('UserID').AsString) = 0 then
  begin
    MessageDlg('Please enter a User.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmAlerts.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datUserText.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datUserText.State in [dsEdit, dsInsert] then datUserText.Post;
    end;
  end;
end;

procedure TfrmAlerts.FormShow(Sender: TObject);
begin
  qryCarriers.Close;
  qryCarriers.open;

  qryUsers.Close;
  qryUsers.Open;

  datUserText.Close;
  datUserText.Open;
end;

procedure TfrmAlerts.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
