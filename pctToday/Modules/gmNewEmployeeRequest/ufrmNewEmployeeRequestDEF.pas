unit ufrmNewEmployeeRequestDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel,
  dxGDIPlusClasses, cxImage, Vcl.ExtCtrls, cxGeometry, dxFramedControl, dxPanel,
  cxCheckBox, cxDBEdit, cxMemo, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxMaskEdit, cxCalendar, cxTextEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions,
  Vcl.ActnList, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  Vcl.PlatformDefaultStyleActnCtrls, System.UITypes;

type
  TfrmNewEmployeeRequestDEF = class(TForm)
    dxPanel1: TdxPanel;
    Shape1: TShape;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    edtFirstName: TcxDBTextEdit;
    dxPanel2: TdxPanel;
    cxImage2: TcxImage;
    cxLabel1: TcxLabel;
    dxPanel3: TdxPanel;
    Shape2: TShape;
    cxLabel10: TcxLabel;
    cxLabel12: TcxLabel;
    edtLocation: TcxDBTextEdit;
    cxLabel11: TcxLabel;
    cxLabel13: TcxLabel;
    cxLabel14: TcxLabel;
    cxLabel15: TcxLabel;
    cxLabel16: TcxLabel;
    Shape3: TShape;
    cxLabel17: TcxLabel;
    Shape4: TShape;
    cxLabel18: TcxLabel;
    mSoftwareNotes: TcxDBMemo;
    mNotes: TcxDBMemo;
    ckDeskPhone: TcxDBCheckBox;
    ckCellPhone: TcxDBCheckBox;
    ckWebCam: TcxDBCheckBox;
    cxLabel6: TcxLabel;
    edtManager: TcxDBTextEdit;
    cxLabel19: TcxLabel;
    ckStandardDesktop: TcxDBCheckBox;
    cxLabel20: TcxLabel;
    ckLaptop: TcxDBCheckBox;
    cxLabel21: TcxLabel;
    cxLabel22: TcxLabel;
    ckStandardApplications: TcxDBCheckBox;
    cxLabel23: TcxLabel;
    ckAdobeCreator: TcxDBCheckBox;
    cxLabel24: TcxLabel;
    ckCabWareVision: TcxDBCheckBox;
    cxLabel25: TcxLabel;
    ckAcceliCAD: TcxDBCheckBox;
    cxLabel26: TcxLabel;
    ckDropBox: TcxDBCheckBox;
    cxLabel27: TcxLabel;
    cbPCTToday: TcxDBLookupComboBox;
    cxLabel28: TcxLabel;
    cbFolderAccess: TcxDBLookupComboBox;
    datRequest: TFDQuery;
    dsRequest: TDataSource;
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acSave: TAction;
    acCancel: TAction;
    acSubmit: TAction;
    qryDepartments: TFDQuery;
    qryOffices: TFDQuery;
    qryPctTodayMimic: TFDQuery;
    qryFolderAccessMimic: TFDQuery;
    dsDepartments: TDataSource;
    dsOffices: TDataSource;
    dsPctTodayMimic: TDataSource;
    dsFolderAccessMimic: TDataSource;
    qryManager: TFDQuery;
    dsManager: TDataSource;
    qryJobTitles: TFDQuery;
    dsJobTitles: TDataSource;
    qryEmployeeInfo: TFDQuery;
    dsEmployeeInfo: TDataSource;
    edtJobTitle: TcxDBTextEdit;
    edtOffce: TcxDBTextEdit;
    edtDepartment: TcxDBTextEdit;
    edtTargetStartDate: TcxDBDateEdit;
    cmdSendToIT: TFDCommand;
    qrySubmittedToIT: TFDQuery;
    cxLabel5: TcxLabel;
    ckTeams: TcxDBCheckBox;
    cxLabel29: TcxLabel;
    edtTargetSetupDate: TcxDBDateEdit;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acSubmitExecute(Sender: TObject);
    procedure datRequestNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure qryManagerAfterOpen(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FEmployeeID: integer;
    FManagerID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property EmployeeID: integer read FEmployeeID write FEmployeeID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmNewEmployeeRequestDEF: TfrmNewEmployeeRequestDEF;

implementation

{$R *.dfm}

uses udmNewEmployeeRequest;

procedure TfrmNewEmployeeRequestDEF.acCancelExecute(Sender: TObject);
begin
  datRequest.Cancel;
end;

procedure TfrmNewEmployeeRequestDEF.acSaveExecute(Sender: TObject);
begin
  if datRequest.State in [dsEdit, dsinsert] then datRequest.Post;
end;

procedure TfrmNewEmployeeRequestDEF.acSubmitExecute(Sender: TObject);
begin
  if datRequest.State in [dsEdit, dsinsert] then datRequest.Post;
  if (MessageDlg('Submit to IT?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdSendToIT.ParamByName('EmployeeID').AsInteger := FEmployeeID;
    cmdSendToIT.ParamByName('UserID').AsString := FUserID;
    cmdSendToIT.Execute();
    MessageDlg('Submitted to IT.', mtConfirmation, [mbOK], 0);
    Close;
  end;
end;

procedure TfrmNewEmployeeRequestDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datRequest.Active and (datRequest.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
  acSubmit.Enabled := not(acSave.Enabled);
end;

procedure TfrmNewEmployeeRequestDEF.datRequestNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ManagerID').AsInteger := FManagerID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmNewEmployeeRequestDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datRequest.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datRequest.Post
    else
      datRequest.Cancel;
  end;
  qrySubmittedToIT.Close;
  qrySubmittedToIT.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  qrySubmittedToIT.Open();
  if qrySubmittedToIT.RecordCount = 1 then
  begin
    if not(qrySubmittedToIT.FieldByName('SubmittedToIT').AsBoolean) then
    begin
      if (MessageDlg('Submit Helpdesk Ticket?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      begin
        cmdSendToIT.ParamByName('EmployeeID').AsInteger := FEmployeeID;
        cmdSendToIT.ParamByName('UserID').AsString := FUserID;
        cmdSendToIT.Execute();
        MessageDlg('Submitted to IT.', mtConfirmation, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TfrmNewEmployeeRequestDEF.FormShow(Sender: TObject);
begin
  qryDepartments.Close;
  qryDepartments.Open();

  qryJobTitles.Close;
  qryJobTitles.Open();

  qryOffices.Close;
  qryOffices.Open();

  qryPctTodayMimic.Close;
  qryPctTodayMimic.Open();

  qryFolderAccessMimic.Close;
  qryFolderAccessMimic.Open();

  qryManager.Close;
  qryManager.ParamByName('UserID').AsString := FUserID;
  qryManager.Open();

  qryEmployeeInfo.Close;
  qryEmployeeInfo.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  qryEmployeeInfo.Open();

  datRequest.Close;
  datRequest.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  datRequest.Open();
  if datRequest.RecordCount = 0 then
    edtFirstName.SetFocus
  else
    ActionToolBar1.SetFocus;
end;

procedure TfrmNewEmployeeRequestDEF.qryManagerAfterOpen(DataSet: TDataSet);
begin
  FManagerID  := DataSet.FieldByName('ID').AsInteger;
end;

end.
