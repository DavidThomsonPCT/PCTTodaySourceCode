unit ufrmSalesRepsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, Data.DB, Data.Win.ADODB, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxCurrencyEdit, cxDBEdit,
  cxMaskEdit, cxDropDownEdit, cxImageComboBox, Vcl.StdCtrls, cxTextEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, System.ImageList,
  Vcl.ImgList, cxImageList, System.UITypes, cxLabel;

type
  TfrmSalesRepsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlSalesRep: TJvCaptionPanel;
    datSalesReps: TADODataSet;
    dsSalesReps: TDataSource;
    qryUsers: TADODataSet;
    dsUsers: TDataSource;
    qryRegion: TADODataSet;
    dsRegion: TDataSource;
    edtSalesRep: TcxDBTextEdit;
    edtName: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    User: TLabel;
    Label13: TLabel;
    edtActive: TcxDBImageComboBox;
    edtIsSalesPerson: TcxDBImageComboBox;
    edtIsPDS: TcxDBImageComboBox;
    edtIsCab: TcxDBImageComboBox;
    edtIsApp: TcxDBImageComboBox;
    edtIsSS: TcxDBImageComboBox;
    edtLastJob: TcxDBCurrencyEdit;
    edtIsFL: TcxDBImageComboBox;
    edtUserID: TcxDBLookupComboBox;
    edtDesignEng: TcxDBLookupComboBox;
    edtCustomerRep: TcxDBLookupComboBox;
    edtRegion: TcxDBLookupComboBox;
    Label12: TLabel;
    qrySalesRepExists: TADODataSet;
    btnJobNum: TButton;
    cxImageList1: TcxImageList;
    Label14: TLabel;
    edtIsDS: TcxDBImageComboBox;
    Label15: TLabel;
    edtIsWC: TcxDBImageComboBox;
    Label16: TLabel;
    edtIsCF: TcxDBImageComboBox;
    pnlProductLineReps: TJvCaptionPanel;
    datAssigned: TADODataSet;
    dsAssigned: TDataSource;
    cxLabel1: TcxLabel;
    qrySalesRepList: TADODataSet;
    dsSalesRepsList: TDataSource;
    qryActiveSalesReps: TADODataSet;
    dsActiveSalesReps: TDataSource;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cbDesignRep: TcxDBLookupComboBox;
    cbWindowRep: TcxDBLookupComboBox;
    cbCarpetRep: TcxDBLookupComboBox;
    cbWoodRep: TcxDBLookupComboBox;
    cbTileRep: TcxDBLookupComboBox;
    cbFloorRep: TcxDBLookupComboBox;
    cbCounterTopRep: TcxDBLookupComboBox;
    cbApplianceRep: TcxDBLookupComboBox;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnJobNumClick(Sender: TObject);
    procedure datSalesRepsBeforePost(DataSet: TDataSet);
    procedure edtAppliancePropertiesInitPopup(Sender: TObject);
    procedure edtAppliancePropertiesCloseUp(Sender: TObject);
    procedure datAssignedNewRecord(DataSet: TDataSet);
  private
    FSalesRep: String;
    FUserID: String;
    procedure SetSalesRep(const Value: String);
    procedure SetUserID(const Value: String);
    function SalesRepExists(const aSalesRep: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property SalesRep: String read FSalesRep write SetSalesRep;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmSalesRepsDEF: TfrmSalesRepsDEF;

implementation

{$R *.dfm}

uses udmSalesReps;

{ TfrmSalesRepsDEF }

procedure TfrmSalesRepsDEF.acCancelExecute(Sender: TObject);
begin
  datSalesReps.Cancel;
  datAssigned.Cancel;
end;

procedure TfrmSalesRepsDEF.acSaveExecute(Sender: TObject);
begin
  if datSalesReps.State in [dsEdit, dsInsert] then datSalesReps.Post;
  if datAssigned.State in [dsEdit, dsInsert] then datAssigned.Post;
end;

procedure TfrmSalesRepsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSalesReps.Active and (datSalesReps.State in [dsEdit, dsinsert])) or
      (datAssigned.Active and (datAssigned.State in [dsEdit, dsinsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSalesRepsDEF.btnJobNumClick(Sender: TObject);
begin
  MessageDlg('Please contact IT.'+#13+#10+'Sales Rep Job # ranges must be created manually.', mtInformation, [mbOK], 0);
end;

procedure TfrmSalesRepsDEF.datAssignedNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('SalesRep').AsString := FSalesRep;
end;

procedure TfrmSalesRepsDEF.datSalesRepsBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and (SalesRepExists(DataSet.FieldByName('SalesRep').AsString)) then
  begin
    MessageDlg('Cannot create New Sales Rep.'+#13+#10+'Sales Rep Initials already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmSalesRepsDEF.edtAppliancePropertiesCloseUp(Sender: TObject);
begin
  TcxdbLookupComboBox(Sender).Properties.ListSource := dsSalesRepsList;
end;

procedure TfrmSalesRepsDEF.edtAppliancePropertiesInitPopup(Sender: TObject);
begin
  TcxdbLookupComboBox(Sender).Properties.ListSource := dsActiveSalesReps;
end;

procedure TfrmSalesRepsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datSalesReps.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datSalesReps.Post
    else
      datSalesReps.Cancel;
  end;
end;

procedure TfrmSalesRepsDEF.FormShow(Sender: TObject);
begin
  qryUsers.Close;
  qryRegion.Close;

  qryUsers.Open;
  qryRegion.Open;

  qrySalesRepList.Close;
  qrySalesRepList.Open;

  qryActiveSalesReps.Close;
  qryActiveSalesReps.Open;

  datSalesReps.Close;
  datSalesReps.Parameters.ParamByName('SalesRep').Value := FSalesRep;
  datSalesReps.Open;

  datAssigned.Close;
  datAssigned.Parameters.ParamByName('SalesRep').Value := FSalesRep;
  datAssigned.Open;

  cbApplianceRep.Style.Color := dmSalesReps.styAppliances.Color;
  cbCounterTopRep.Style.Color := dmSalesReps.stySolidSurface.Color;
  cbFloorRep.Style.Color := dmSalesReps.styFlooring.Color;
  cbTileRep.Style.Color := dmSalesReps.styTile.Color;
  cbWoodRep.Style.Color := dmSalesReps.styWood.Color;
  cbCarpetRep.Style.Color := dmSalesReps.styCarpet.Color;
  cbWindowRep.Style.Color := dmSalesReps.styWindow.Color;
  cbDesignRep.Style.Color := dmSalesReps.styDesignService.Color;

  edtIsCab.Style.Color := dmSalesReps.styCabinets.Color;
  edtIsApp.Style.Color := dmSalesReps.styAppliances.Color;
  edtIsSS.Style.Color := dmSalesReps.stySolidSurface.Color;
  edtIsCF.Style.Color := dmSalesReps.stySolidSurface.Color;
  edtIsFL.Style.Color := dmSalesReps.styTile.Color;
  edtIsDS.Style.Color := dmSalesReps.styDesignService.Color;
  edtIsWC.Style.Color := dmSalesReps.styWindow.Color;
end;

function TfrmSalesRepsDEF.SalesRepExists(const aSalesRep: String): boolean;
begin
  Result := False;
  qrySalesRepExists.Close;
  qrySalesRepExists.Parameters.ParamByName('SalesRep').Value := aSalesRep;
  qrySalesRepExists.Open;
  Result := (qrySalesrepExists.RecordCount > 0) and (qrySalesrepExists.FieldByName('SalesRepExists').AsInteger > 0);
  qrySalesRepExists.Close;
end;

procedure TfrmSalesRepsDEF.SetSalesRep(const Value: String);
begin
  FSalesRep := Value;
end;

procedure TfrmSalesRepsDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
