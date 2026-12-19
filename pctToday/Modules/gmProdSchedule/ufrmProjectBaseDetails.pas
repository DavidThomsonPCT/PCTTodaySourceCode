unit ufrmProjectBaseDetails;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit, cxDBEdit, cxTextEdit,
  cxLabel, Data.DB, Data.Win.ADODB, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxMemo;

type
  TfrmProjectBaseDetails = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    datBaseInfo: TADODataSet;
    dsBaseInfo: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtBidRevision: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    cbInteriorMaterial: TcxDBComboBox;
    qryBidRevision: TADODataSet;
    dsBidRevision: TDataSource;
    qryWoodTypes: TADODataSet;
    dsWoodTypes: TDataSource;
    cbExteriorMaterial: TcxDBLookupComboBox;
    edtApplication: TcxDBTextEdit;
    qryDoorStyles: TADODataSet;
    dsDoorStyles: TDataSource;
    cbDoorStyle: TcxDBLookupComboBox;
    cbHingesSlides: TcxDBComboBox;
    cbCrownMolding: TcxDBComboBox;
    cbDrawerBoxes: TcxDBComboBox;
    mFreatures: TcxDBMemo;
    cbHardware: TcxDBComboBox;
    cxLabel11: TcxLabel;
    cbKitchenCeilingHeight: TcxDBComboBox;
    cxLabel12: TcxLabel;
    cbUppers: TcxDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure datBaseInfoNewRecord(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbExteriorFinishPropertiesChange(Sender: TObject);
  private
    FBidRevisionID: integer;
    { Private declarations }
  public
    { Public declarations }
    property BidRevisionID: integer read FBidRevisionID write FBidRevisionID;
  end;

var
  frmProjectBaseDetails: TfrmProjectBaseDetails;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmProjectBaseDetails.acCancelExecute(Sender: TObject);
begin
  datBaseInfo.Cancel;
end;

procedure TfrmProjectBaseDetails.acSaveExecute(Sender: TObject);
begin
  if datBaseInfo.State in dsEditModes then datBaseInfo.Post;
end;

procedure TfrmProjectBaseDetails.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datBaseInfo.State in dsEditModes;
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProjectBaseDetails.cbExteriorFinishPropertiesChange(
  Sender: TObject);
begin
  if (datBaseInfo.State in dsEditModes) then
    datBaseInfo.FieldByName('ExteriorFinish').AsString := qryWoodTypes.FieldByName('Application').AsString;
end;

procedure TfrmProjectBaseDetails.datBaseInfoNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('BidRevisionID').AsInteger := FBidRevisionID;
end;

procedure TfrmProjectBaseDetails.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datBaseInfo.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datBaseInfo.Post
    else
      datBaseInfo.Cancel;
  end;
end;

procedure TfrmProjectBaseDetails.FormShow(Sender: TObject);
begin
  qryWoodTypes.Close;
  qryWoodTypes.Open;

  qryDoorStyles.Close;
  qryDoorStyles.Open;

  qryBidRevision.Close;
  qryBidRevision.Parameters.ParamByName('BidRevisionID').Value := FBidRevisionID;
  qryBidRevision.Open;

  datBaseInfo.Close;
  datBaseInfo.Parameters.ParamByName('BidRevisionID').Value := FBidRevisionID;
  datBaseInfo.Open;
end;

end.
