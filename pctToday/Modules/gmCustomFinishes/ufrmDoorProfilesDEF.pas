unit ufrmDoorProfilesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.DBCtrls, cxCurrencyEdit,
  cxDBEdit, cxTextEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxImage,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  System.UITypes;

type
  TfrmDoorProfilesDEF = class(TForm)
    alDB: TActionList;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    pnlTop: TPanel;
    tbPCT: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    Separator1: TToolButton;
    dsDoorProfile: TDataSource;
    datDoorProfile: TFDQuery;
    JvCaptionPanel1: TJvCaptionPanel;
    datDoorProfileCabwareDoorNumberID: TIntegerField;
    datDoorProfileProductionDoorNumber: TWideStringField;
    datDoorProfileGroupID: TIntegerField;
    datDoorProfileDoorName: TWideStringField;
    datDoorProfileStyleWidth: TWideStringField;
    datDoorProfileInsideEdge: TWideStringField;
    datDoorProfileOutsideEdge: TWideStringField;
    datDoorProfilePanelType: TWideStringField;
    datDoorProfileDoorType: TWideStringField;
    datDoorProfileStandardOverlayoutsideEdge: TWideStringField;
    datDoorProfileFullOverlayFramelessoutsideEdge: TWideStringField;
    datDoorProfileInsetoutsideEdge: TWideStringField;
    datDoorProfileBeadedInsetoutsideEdge: TWideStringField;
    datDoorProfileGSeriesDoorNumber: TWideStringField;
    datDoorProfileDrawerStyle: TWideStringField;
    datDoorProfileMinimumDoorSizeWH: TWideStringField;
    datDoorProfileMinimumSolidDrawerFrontSizeWH: TWideStringField;
    datDoorProfileMinimumDB1RoutedDrawerFrontSizeWH: TWideStringField;
    datDoorProfileMinimumDB3RoutedDrawerFrontSizeWH: TWideStringField;
    datDoorProfileMinimum5PieceDrawerFrontSizeWH: TWideStringField;
    datDoorProfileChangesActions: TWideStringField;
    datDoorProfileMaterial: TWideStringField;
    datDoorProfileFinish: TWideStringField;
    datDoorProfileProfile: TBlobField;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label2: TLabel;
    Label3: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label4: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label5: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label6: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label7: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label8: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    Label9: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    Label10: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    Label11: TLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    Label12: TLabel;
    cxDBTextEdit11: TcxDBTextEdit;
    Label13: TLabel;
    cxDBTextEdit12: TcxDBTextEdit;
    Label14: TLabel;
    cxDBTextEdit13: TcxDBTextEdit;
    Label15: TLabel;
    cxDBTextEdit14: TcxDBTextEdit;
    Label16: TLabel;
    cxDBTextEdit15: TcxDBTextEdit;
    Label17: TLabel;
    cxDBTextEdit16: TcxDBTextEdit;
    Label18: TLabel;
    cxDBTextEdit17: TcxDBTextEdit;
    Label19: TLabel;
    cxDBTextEdit18: TcxDBTextEdit;
    Label20: TLabel;
    cxDBTextEdit19: TcxDBTextEdit;
    Label21: TLabel;
    cxDBTextEdit20: TcxDBTextEdit;
    Label22: TLabel;
    cxDBTextEdit21: TcxDBTextEdit;
    Label23: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBImage1: TcxDBImage;
    qryOPDoors: TFDQuery;
    dsOPDoors: TDataSource;
    cbCabwareDoorNumberID: TcxDBLookupComboBox;
    Label24: TLabel;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datDoorProfileBeforePost(DataSet: TDataSet);
  private
    FCabwareDoorNumberID: integer;
    function DoorLinkValueExists(const aDoorLinkValue: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property CabwareDoorNumberID: integer read FCabwareDoorNumberID write FCabwareDoorNumberID;
  end;

var
  frmDoorProfilesDEF: TfrmDoorProfilesDEF;

implementation

{$R *.dfm}

uses udmCustomFinishes;

procedure TfrmDoorProfilesDEF.acCancelExecute(Sender: TObject);
begin
  datDoorProfile.Cancel;
end;

procedure TfrmDoorProfilesDEF.acNewExecute(Sender: TObject);
begin
  if datDoorProfile.State in dsEditModes then datDoorProfile.Post;
  datDoorProfile.Insert;
end;

procedure TfrmDoorProfilesDEF.acSaveExecute(Sender: TObject);
begin
  if datDoorProfile.State in dsEditModes then datDoorProfile.Post;
end;

procedure TfrmDoorProfilesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datDoorProfile.Active and (datDoorProfile.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmDoorProfilesDEF.datDoorProfileBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('CabwareDoorNumberID').IsNull then
  begin
    MessageDlg('Please enter a Door Link Value.', mtError, [mbOK], 0);
    Abort;
  end;

  if DoorLinkValueExists(DataSet.FieldByName('CabwareDoorNumberID').AsInteger) then
  begin
    MessageDlg('Door Link Value already Linked', mtError, [mbOK], 0);
    Abort;
  end;

end;

function TfrmDoorProfilesDEF.DoorLinkValueExists(
  const aDoorLinkValue: integer): boolean;
begin
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('DoorLinkValue').AsInteger := aDoorLinkValue;
  qryAlreadyExists.Open();
   Result :=
    (qryAlreadyExists.RecordCount = 1) and (qryAlreadyExists.FieldByName('FoundCount').AsInteger > 0);
  qryAlreadyExists.Close;
end;

procedure TfrmDoorProfilesDEF.FormShow(Sender: TObject);
begin
  qryOPDoors.Close;
  qryOPDoors.Open();

  datDoorProfile.Close;
  datDoorProfile.ParamByName('CabwareDoorNumberID').AsInteger := FCabwareDoorNumberID;
  datDoorProfile.Open();
end;

end.
