unit ufrmCabinetContractRoomsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxCurrencyEdit, cxDBEdit, cxLabel, cxImage, cxMemo,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.StdCtrls, System.UITypes;

type
  TfrmCabinetContractRoomsDEF = class(TForm)
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    acNew: TAction;
    datRoom: TFDQuery;
    dsRoom: TDataSource;
    qryRoomLocations: TFDQuery;
    dsRoomLocations: TDataSource;
    qryInstallRoomTypes: TFDQuery;
    dsInstallRoomTypes: TDataSource;
    qryRoomTypes: TFDQuery;
    dsRoomTypes: TDataSource;
    qryProjectRooms: TFDQuery;
    dsProjectRooms: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    cbRoomTypeID: TcxDBLookupComboBox;
    mNotes: TcxDBMemo;
    iImage: TcxDBImage;
    cbRoomCategoryID: TcxDBLookupComboBox;
    cxLabel4: TcxLabel;
    edtBase: TcxDBCurrencyEdit;
    cxLabel5: TcxLabel;
    edtUpper: TcxDBCurrencyEdit;
    cxLabel6: TcxLabel;
    edtFullHeight: TcxDBCurrencyEdit;
    cxLabel7: TcxLabel;
    edtIsland: TcxDBCurrencyEdit;
    cxLabel8: TcxLabel;
    edtPeninsula: TcxDBCurrencyEdit;
    cxLabel9: TcxLabel;
    edtMisc: TcxDBCurrencyEdit;
    cbProjectRoomID: TcxDBLookupComboBox;
    edtRoomNumber: TcxDBCurrencyEdit;
    edtInstallType: TcxTextEdit;
    qryPlanInfo: TFDQuery;
    dsPlanInfo: TDataSource;
    pnlPlanInfo: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    edtPlan: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtPlanName: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtContractAddendum: TcxDBTextEdit;
    procedure cbRoomTypeIDPropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datRoomNewRecord(DataSet: TDataSet);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure iImageDblClick(Sender: TObject);
  private
    FContractID: integer;
    FProjectID: integer;
    FRoomID: integer;
    FContractAddendumID: integer;
    FPlanID: integer;
    { Private declarations }
    procedure GetInstallType(const aInstallTypeID: integer);
  public
    { Public declarations }
    property RoomID: integer read FRoomID write FRoomID;
    property ContractID: integer read FContractID write FContractID;
    property ProjectID: integer read FProjectID write FProjectID;
    property PlanID: integer read FPlanID write FPlanID;
    property ContractAddendumID: integer read FContractAddendumID write FContractAddendumID;  end;

var
  frmCabinetContractRoomsDEF: TfrmCabinetContractRoomsDEF;

implementation

{$R *.dfm}

uses udmCabinetContract, ufrmContractRoomImage;

procedure TfrmCabinetContractRoomsDEF.acCancelExecute(Sender: TObject);
begin
  datRoom.Cancel;
end;

procedure TfrmCabinetContractRoomsDEF.acNewExecute(Sender: TObject);
begin
  datRoom.Insert;
  edtRoomNumber.SetFocus;
end;

procedure TfrmCabinetContractRoomsDEF.acSaveExecute(Sender: TObject);
begin
  if datRoom.State in dsEditModes then datRoom.Post;
end;

procedure TfrmCabinetContractRoomsDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datRoom.Active and (datRoom.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmCabinetContractRoomsDEF.cbRoomTypeIDPropertiesChange(
  Sender: TObject);
begin
  GetInstallType(StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0));
end;

procedure TfrmCabinetContractRoomsDEF.datRoomNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractID').AsInteger := FContractID;
  DataSet.FieldByName('PlanID').AsInteger := FPlanID;
  DataSet.FieldByName('ContractAddendumID').AsInteger := FContractAddendumID;
end;

procedure TfrmCabinetContractRoomsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datRoom.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datRoom.Post
    else
      datRoom.Cancel;
  end;
end;

procedure TfrmCabinetContractRoomsDEF.FormShow(Sender: TObject);
begin
  if ProjectID = 0 then
  begin
    pnlPlanInfo.Visible := False;
    Self.Height := Self.Height - pnlPlanInfo.Height;
  end;

  qryRoomTypes.Close;
  qryRoomTypes.Open();

  qryProjectRooms.Close;
  qryProjectRooms.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectRooms.Open();

  qryRoomLocations.Close;
  qryRoomLocations.Open();

  qryInstallRoomTypes.Close;
  qryInstallRoomTypes.Open();

  qryPlanInfo.Close;
  qryPlanInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryPlanInfo.ParamByName('PlanID').AsInteger := FPlanID;
  qryPlanInfo.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
  qryPlanInfo.Open();

  datRoom.Close;
  datRoom.ParamByName('RoomID').AsInteger := FRoomID;
  datRoom.Open();
end;

procedure TfrmCabinetContractRoomsDEF.GetInstallType(
  const aInstallTypeID: integer);
begin
  edtInstallType.Clear;
  qryInstallRoomTypes.Close;
  qryInstallRoomTypes.ParamByName('RoomTypeID').AsInteger := aInstallTypeID;
  qryInstallRoomTypes.Open();
  if qryInstallRoomTypes.RecordCount = 1 then
  begin
    edtInstallType.Text := qryInstallRoomTypes.FieldByName('Description').AsString;
  end;
  qryInstallRoomTypes.Close;
end;

procedure TfrmCabinetContractRoomsDEF.iImageDblClick(Sender: TObject);
var
  frmContractRoomImage: TfrmContractRoomImage;
begin
  inherited;
  frmContractRoomImage := TfrmContractRoomImage.Create(Self);
  try
    frmContractRoomImage.RoomID := FRoomID;
    frmContractRoomImage.ShowModal;
  finally
    frmContractRoomImage.Release;

    datRoom.Close;
    datRoom.ParamByName('RoomID').AsInteger := FRoomID;
    datRoom.Open();
  end;
end;

end.
