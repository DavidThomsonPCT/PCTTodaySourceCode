unit ufrmProductReWorkDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxDBEdit, cxMemo, cxTextEdit, cxLabel, System.UITypes,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit, Vcl.StdCtrls,
  Vcl.Grids, Vcl.DBGrids, ShellAPI, cxHyperLinkEdit, dxUIAClasses, Vcl.Menus;

type
  TfrmProductReWorkDEF = class(TForm)
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    pnlProductLine: TPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlRework: TJvCaptionPanel;
    datRework: TFDQuery;
    dsRework: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel4: TcxLabel;
    edtID: TcxDBTextEdit;
    mDescription: TcxDBMemo;
    edtMainDeptDate: TcxDBDateEdit;
    edtMainDeptBy: TcxDBTextEdit;
    edtMainDepartmentID: TcxDBLookupComboBox;
    edtSubDepartmentID: TcxDBLookupComboBox;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    dsJobInfo: TDataSource;
    qryJobInfo: TFDQuery;
    pnlJobInfo: TJvCaptionPanel;
    Label8: TLabel;
    Label17: TLabel;
    Label3: TLabel;
    Label11: TLabel;
    Label18: TLabel;
    Label15: TLabel;
    Label5: TLabel;
    Label16: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label19: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label35: TLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtSalesInitials: TcxDBTextEdit;
    edtPDSSalesRep: TcxDBTextEdit;
    edtOwner: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtBuyer: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtStage: TcxDBTextEdit;
    edtStageAmount: TcxDBCurrencyEdit;
    edtStageDate: TcxDBDateEdit;
    mProductDescription: TcxDBMemo;
    edtpdPlan: TcxDBTextEdit;
    edtElevation: TcxDBTextEdit;
    edtLayout: TcxDBTextEdit;
    dsWorkInfo: TDataSource;
    qryWOInfo: TFDQuery;
    pnlWOInfo: TJvCaptionPanel;
    Label10: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label9: TLabel;
    Label24: TLabel;
    Label29: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    edtWOLoginBy: TcxDBTextEdit;
    edtWOLoginDate: TcxDBDateEdit;
    edtDescription: TcxDBMemo;
    edtCompleteDate: TcxDBDateEdit;
    edtCompleteBy: TcxDBTextEdit;
    edtWOType: TcxDBTextEdit;
    edtSubDeptDate: TcxDBDateEdit;
    cxLabel9: TcxLabel;
    edtSubDeptBy: TcxDBTextEdit;
    edtCost: TcxDBCurrencyEdit;
    cxLabel10: TcxLabel;
    edtCostDate: TcxDBDateEdit;
    cxLabel12: TcxLabel;
    edtCostBy: TcxDBTextEdit;
    edtLoginDate: TcxDBDateEdit;
    cxLabel13: TcxLabel;
    edtLoginBy: TcxDBTextEdit;
    qryMainDepartment: TFDQuery;
    dsMainDeprtment: TDataSource;
    qrySubDepartment: TFDQuery;
    dsSubDepartment: TDataSource;
    GroupBox1: TGroupBox;
    cxLabel14: TcxLabel;
    cxLabel11: TcxLabel;
    edtFailureIdentifiedDate: TcxDBDateEdit;
    cxLabel5: TcxLabel;
    edtFailureIdentifiedBy: TcxDBTextEdit;
    edtFailureAddressedDate: TcxDBDateEdit;
    cxLabel8: TcxLabel;
    edtFailureAddressedBy: TcxDBTextEdit;
    mFailureAddressed: TcxDBMemo;
    mFailureIdentified: TcxDBMemo;
    btnJobFolderLink: TButton;
    Label12: TLabel;
    edtImagePath: TcxDBHyperLinkEdit;
    cxLabel3: TcxLabel;
    edtCancelledDate: TcxDBDateEdit;
    edtCancelledBy: TcxDBTextEdit;
    cxLabel15: TcxLabel;
    btnUploadDocs: TToolButton;
    cxLabel16: TcxLabel;
    cbMainErrorID: TcxDBLookupComboBox;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    PDSMainErrors1: TMenuItem;
    qryMainErrors: TFDQuery;
    dsMainErrors: TDataSource;
    btnErrorDocsFolder: TButton;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datReworkNewRecord(DataSet: TDataSet);
    procedure datReworkBeforePost(DataSet: TDataSet);
    procedure edtSubDepartmentIDPropertiesCloseUp(Sender: TObject);
    procedure edtMainDepartmentIDPropertiesCloseUp(Sender: TObject);
    procedure edtFailureIdentifiedDatePropertiesChange(Sender: TObject);
    procedure edtFailureAddressedDatePropertiesChange(Sender: TObject);
    procedure mFailureIdentifiedPropertiesChange(Sender: TObject);
    procedure mFailureAddressedPropertiesChange(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure edtCostEnter(Sender: TObject);
    procedure edtCancelledDatePropertiesCloseUp(Sender: TObject);
    procedure datReworkAfterPost(DataSet: TDataSet);
    procedure PDSMainErrors1Click(Sender: TObject);
    procedure btnUploadDocsClick(Sender: TObject);
    procedure btnErrorDocsFolderClick(Sender: TObject);
    procedure datReworkAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    FID, FWOID: integer;
    FCabinets, FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    FProductLineID: integer;
    FUserID: string;
    FJobID: integer;
    procedure GetRework(const aID: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetWOInfo(const aWOID: integer);
    procedure GetLookupData;
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property WOID: integer read FWOID write FWOID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmProductReWorkDEF: TfrmProductReWorkDEF;

implementation

{$R *.dfm}

uses udmProductReworks, ugasBinder, ufrmProductErrorCost, ufrmMainErrorsDEF,
    ufrmUploadErrorDocs;

procedure TfrmProductReWorkDEF.acCancelExecute(Sender: TObject);
begin
  datRework.Cancel;
end;

procedure TfrmProductReWorkDEF.acSaveExecute(Sender: TObject);
begin
  if datRework.State in [dsEdit, dsInsert] then datRework.Post;
end;

procedure TfrmProductReWorkDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datRework.Active and (datRework.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductReWorkDEF.btnErrorDocsFolderClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar(datRework.FieldByName('ErrorDocsFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProductReWorkDEF.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProductReWorkDEF.btnUploadDocsClick(Sender: TObject);
var
  frmUploadErrorDocs: TfrmUploadErrorDocs;
begin
  frmUploadErrorDocs := TfrmUploadErrorDocs.Create(Self);
  try
    frmUploadErrorDocs.ReWorkID := FID;
    frmUploadErrorDocs.JobNum := edtJobNum.Text;
    frmUploadErrorDocs.ShowModal;
  finally
    frmUploadErrorDocs.Release;
    GetRework(FID);
  end;
end;

procedure TfrmProductReWorkDEF.datReworkAfterOpen(DataSet: TDataSet);
begin
  btnErrorDocsFolder.Enabled := False;
  btnErrorDocsFolder.Hint := 'No Error Folder';
  if Length(DataSet.FieldByName('ErrorDocsFolderLink').AsString) > 0 then
  begin
    btnErrorDocsFolder.Enabled := True;
    btnErrorDocsFolder.Hint := DataSet.FieldByName('ErrorDocsFolderLink').AsString;
  end;
end;

procedure TfrmProductReWorkDEF.datReworkAfterPost(DataSet: TDataSet);
begin
  FID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmProductReWorkDEF.datReworkBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Description').AsString) = 0 then
  begin
    MessageDlg('Please enter a Description.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProductReWorkDEF.datReworkNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WOID').AsInteger := FWOID;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('ProductLineID').AsInteger := FProductLineID;
  DataSet.FieldByName('LoginBy').AsString := FUserID;
  DataSet.FieldByName('LoginDate').AsDateTime := Now;
end;

procedure TfrmProductReWorkDEF.edtCancelledDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('CancelledBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('CancelledBy').AsString := FUserID;
  end;
end;

procedure TfrmProductReWorkDEF.edtCostEnter(Sender: TObject);
var
  frmProductErrorCost: TfrmProductErrorCost;
begin
  if Length(datRework.FieldByName('Description').AsString) = 0 then
  begin
    MessageDlg('Please enter a Description.', mtError, [mbOK], 0);
  end
  else
  begin
    Screen.Cursor := crSQLWait;
    if datRework.State in [dsInsert,dsEdit] then datRework.Post;
    frmProductErrorCost := TfrmProductErrorCost.Create(Self);
    try
      frmProductErrorCost.ReWorkID := FID;
      frmProductErrorCost.UserID := FUserID;
      frmProductErrorCost.ShowModal;
    finally
      frmProductErrorCost.Release;
      datReWork.Close;
      GetRework(FID);
    end;
    edtMainDepartmentID.SetFocus;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductReWorkDEF.edtFailureAddressedDatePropertiesChange(
  Sender: TObject);
begin
  if datRework.State in [dsEdit, dsInsert] then
  begin
    if Length(edtFailureIdentifiedDate.Text) = 0 then
    begin
      datRework.FieldByName('FailureAddressedBy').Clear;
      datRework.FieldByName('FailureAddressedDate').Clear;
    end
    else
    begin
      datRework.FieldByName('FailureAddressedBy').AsString := FUserID;
    end;
  end;
end;

procedure TfrmProductReWorkDEF.edtFailureIdentifiedDatePropertiesChange(
  Sender: TObject);
begin
  if datRework.State in [dsEdit, dsInsert] then
  begin
    if Length(edtFailureIdentifiedDate.Text) = 0 then
    begin
      datRework.FieldByName('FailureIdentifiedBy').Clear;
      datRework.FieldByName('FailureIdentifiedDate').Clear;
    end
    else
    begin
      datRework.FieldByName('FailureIdentifiedBy').AsString := FUserID;
    end;
  end;
end;

procedure TfrmProductReWorkDEF.edtMainDepartmentIDPropertiesCloseUp(
  Sender: TObject);
begin
  if datRework.State in [dsEdit, dsInsert] then
  begin
    if Length(edtMainDepartmentID.Text) = 0 then
    begin
      datRework.FieldByName('MainDeptBy').Clear;
      datRework.FieldByName('MainDeptDate').Clear;
    end
    else
    begin
      datRework.FieldByName('MainDeptBy').AsString := FUserID;
      datRework.FieldByName('MainDeptDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmProductReWorkDEF.edtSubDepartmentIDPropertiesCloseUp(
  Sender: TObject);
begin
  if datRework.State in [dsEdit, dsInsert] then
  begin
    if Length(edtSubDepartmentID.Text) = 0 then
    begin
      datRework.FieldByName('SubDeptBy').Clear;
      datRework.FieldByName('SubDeptDate').Clear;
    end
    else
    begin
      datRework.FieldByName('SubDeptBy').AsString := FUserID;
      datRework.FieldByName('SubDeptDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmProductReWorkDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datRework.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datRework.Post
    else
      datRework.Cancel;
  end;
end;

procedure TfrmProductReWorkDEF.FormShow(Sender: TObject);
begin
  FCabinets := FProductLineID = 1;
  FAppliance := FProductLineID = 2;
  FSolidSurface := FProductLineID = 3;
  FTile := FProductLineID = 5;
  FWood := FProductLineID = 6;
  FCarpet := FProductLineID = 7;
  FWindow := FProductLineID = 8;
  FDesign := FProductLineID = 9;
  if FCabinets then
  begin
    pnlProductLine.Caption := 'Cabinets';
    pnlProductLine.Color := gasBinder.styCabinets.Color;
    pnlRework.CaptionColor := gasBinder.styCabinets.Color;
  end
  else
  if FAppliance then
  begin
    pnlProductLine.Caption := 'Appliance';
    pnlProductLine.Color := gasBinder.styAppliance.Color;
    pnlRework.CaptionColor := gasBinder.styAppliance.Color;
  end
  else
  if FSolidSurface then
  begin
    pnlProductLine.Caption := 'Solid Surface';
    pnlProductLine.Color := gasBinder.stySolidSurface.Color;
    pnlRework.CaptionColor := gasBinder.stySolidSurface.Color;
  end
  else
  if FTile then
  begin
    pnlProductLine.Caption := 'Tile';
    pnlProductLine.Color := gasBinder.styTile.Color;
    pnlRework.CaptionColor := gasBinder.styTile.Color;
  end
  else
  if FWood then
  begin
    pnlProductLine.Caption := 'Wood';
    pnlProductLine.Color := gasBinder.styWood.Color;
    pnlRework.CaptionColor := gasBinder.styWood.Color;
  end
  else
  if FCarpet then
  begin
    pnlProductLine.Caption := 'Carpet';
    pnlProductLine.Color := gasBinder.styCarpet.Color;
    pnlRework.CaptionColor := gasBinder.styCarpet.Color;
  end
  else
  if FWindow then
  begin
    pnlProductLine.Caption := 'Window Covering';
    pnlProductLine.Color := gasBinder.styWindow.Color;
    pnlRework.CaptionColor := gasBinder.styWindow.Color;
  end
  else
  if FDesign then
  begin
    pnlProductLine.Caption := 'Design Services';
    pnlProductLine.Color := gasBinder.styDesign.Color;
    pnlRework.CaptionColor := gasBinder.styDesign.Color;
  end;

  GetLookupData;
  GetJobInfo(FJobID);
  GetWOInfo(FWOID);
  GetRework(FID);

  ToolBar1.SetFocus;
end;

procedure TfrmProductReWorkDEF.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := aJobID;
  qryJobInfo.Open;
end;

procedure TfrmProductReWorkDEF.GetLookupData;
begin
  qryMainDepartment.Close;
  qryMainDepartment.Open();

  qrySubDepartment.Close;
  qrySubDepartment.Open();

  qryMainErrors.Close;
  qryMainErrors.Open();
end;

procedure TfrmProductReWorkDEF.GetRework(const aID: integer);
begin
  datRework.Close;
  datRework.ParamByName('ReworkID').AsInteger := aID;
  datRework.Open();
end;

procedure TfrmProductReWorkDEF.GetWOInfo(const aWOID: integer);
begin
  qryWOInfo.Close;
  qryWOInfo.ParamByName('WONum').AsInteger := aWOID;
  qryWOInfo.Open;
end;

procedure TfrmProductReWorkDEF.mFailureAddressedPropertiesChange(
  Sender: TObject);
begin
  if datRework.State in [dsEdit, dsInsert] then
  begin
    if Length(edtSubDepartmentID.Text) = 0 then
    begin
      datRework.FieldByName('FailureAddressedBy').Clear;
      datRework.FieldByName('FailureAddressedDate').Clear;
    end
    else
    begin
      datRework.FieldByName('FailureAddressedBy').AsString := FUserID;
      datRework.FieldByName('FailureAddressedDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmProductReWorkDEF.mFailureIdentifiedPropertiesChange(
  Sender: TObject);
begin
  if datRework.State in [dsEdit, dsInsert] then
  begin
    if Length(edtSubDepartmentID.Text) = 0 then
    begin
      datRework.FieldByName('FailureIdentifiedBy').Clear;
      datRework.FieldByName('FailureIdentifiedDate').Clear;
    end
    else
    begin
      datRework.FieldByName('FailureIdentifiedBy').AsString := FUserID;
      datRework.FieldByName('FailureIdentifiedDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmProductReWorkDEF.PDSMainErrors1Click(Sender: TObject);
var
  frmMainErrorsDEF : TfrmMainErrorsDEF;
begin
  frmMainErrorsDEF := TfrmMainErrorsDEF.Create(Self);
  try
    frmMainErrorsDEF.ShowModal;
  finally
    frmMainErrorsDEF.Release;
  end;
end;

end.
