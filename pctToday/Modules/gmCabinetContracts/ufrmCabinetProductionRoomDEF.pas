unit ufrmCabinetProductionRoomDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxDropDownEdit, cxBlobEdit, cxDBEdit, cxMaskEdit, cxSpinEdit, cxTextEdit,
  Vcl.StdCtrls, Data.DB, FireDAC.Comp.DataSet, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Comp.Client, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, cxMemo, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxImage, System.UITypes, cxCurrencyEdit, cxLabel;

type
  TfrmCabinetProductionRoomDEF = class(TForm)
    datRoom: TFDQuery;
    dsRoom: TDataSource;
    qryRoomTypes: TFDQuery;
    dsRoomTypes: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acAddRoom: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnAdd: TToolButton;
    cbRoomTypeID: TcxDBLookupComboBox;
    mNotes: TcxDBMemo;
    iImage: TcxDBImage;
    qryRoomLocations: TFDQuery;
    dsRoomLocations: TDataSource;
    cbRoomCategoryID: TcxDBLookupComboBox;
    JvCaptionPanel2: TJvCaptionPanel;
    qryPlanInfo: TFDQuery;
    dsPlanInfo: TDataSource;
    edtPlan: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtPlanName: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtAddendum: TcxDBTextEdit;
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
    qryProjectRooms: TFDQuery;
    dsProjectRooms: TDataSource;
    cbProjectRoomID: TcxDBLookupComboBox;
    edtRoomNumber: TcxDBCurrencyEdit;
    Label7: TLabel;
    qryInstallRoomTypes: TFDQuery;
    dsInstallRoomTypes: TDataSource;
    edtInstallType: TcxTextEdit;
    edtRoomName: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure datRoomNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure iImageDblClick(Sender: TObject);
    procedure acAddRoomExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datRoomAfterPost(DataSet: TDataSet);
    procedure datRoomBeforePost(DataSet: TDataSet);
    procedure cbRoomTypeIDPropertiesChange(Sender: TObject);
  private
    FContractAddendumID: integer;
    FRoomID: integer;
    FPlanID: integer;
    FProjectID: integer;
    procedure GetInstallType(const aInstallTypeID: integer);
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property PlanID: integer read FPlanID write FPlanID;
    property ContractAddendumID: integer read FContractAddendumID write FContractAddendumID;
    property RoomID: integer read FRoomID write FRoomID;
  end;

var
  frmCabinetProductionRoomDEF: TfrmCabinetProductionRoomDEF;

implementation

{$R *.dfm}

uses udmCabinetContract, ufrmContractRoomImage;

procedure TfrmCabinetProductionRoomDEF.acAddRoomExecute(Sender: TObject);
begin
  if datRoom.State in [dsEdit, dsInsert] then datRoom.Post;
  datRoom.Insert;
  edtRoomNumber.SetFocus;
end;

procedure TfrmCabinetProductionRoomDEF.acCancelExecute(Sender: TObject);
begin
  datRoom.Cancel;
end;

procedure TfrmCabinetProductionRoomDEF.acSaveExecute(Sender: TObject);
begin
  if datRoom.State in [dsEdit, dsinsert] then datRoom.Post;
end;

procedure TfrmCabinetProductionRoomDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datRoom.Active and (datRoom.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acAddRoom.Enabled := not(acSave.Enabled);
end;

procedure TfrmCabinetProductionRoomDEF.cbRoomTypeIDPropertiesChange(Sender: TObject);
begin
  GetInstallType(StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0));
end;

procedure TfrmCabinetProductionRoomDEF.datRoomAfterPost(DataSet: TDataSet);
begin
  FRoomID := DataSet.FieldByName('ID').Asinteger;
end;

procedure TfrmCabinetProductionRoomDEF.datRoomBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('RoomTypeID').IsNull then
  begin
    MessageDlg('Please select a Room Type.', mtWarning, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('RoomLocationID').IsNull then
  begin
    MessageDlg('Please select a Room Loaction.', mtWarning, [mbOK], 0);
    Abort;
  end;

end;

procedure TfrmCabinetProductionRoomDEF.datRoomNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PlanID').AsInteger := FPlanID;
  DataSet.FieldByName('ContractAddendumID').AsInteger := FContractAddendumID;
end;

procedure TfrmCabinetProductionRoomDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datRoom.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datRoom.Post
    else
      datRoom.Cancel;
  end;
end;

procedure TfrmCabinetProductionRoomDEF.FormShow(Sender: TObject);
begin
  qryRoomTypes.Close;
  qryRoomTypes.Open();

  qryProjectRooms.Close;
  qryProjectRooms.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectRooms.Open();

  qryRoomLocations.Close;
  qryRoomLocations.Open();

  qryPlanInfo.Close;
  qryPlanInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryPlanInfo.ParamByName('PlanID').AsInteger := FPlanID;
  qryPlanInfo.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
  qryPlanInfo.Open();

  qryInstallRoomTypes.Close;
  qryInstallRoomTypes.Open();

  datRoom.Close;
  datRoom.ParamByName('RoomID').AsInteger := FRoomID;
  datRoom.Open();
end;

procedure TfrmCabinetProductionRoomDEF.GetInstallType(const aInstallTypeID: integer);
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

procedure TfrmCabinetProductionRoomDEF.iImageDblClick(Sender: TObject);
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
