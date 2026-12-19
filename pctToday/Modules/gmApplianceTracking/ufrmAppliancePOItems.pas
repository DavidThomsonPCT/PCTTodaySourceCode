unit ufrmAppliancePOItems;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxTextEdit,
  cxCurrencyEdit, cxCalendar, Vcl.ExtCtrls, Datasnap.DBClient,
  Datasnap.Provider, Vcl.ComCtrls, Vcl.ToolWin, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, System.Actions, Vcl.ActnList, cxContainer, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, cxDropDownEdit,
  cxImageComboBox, cxDBEdit, cxMemo, Vcl.StdCtrls, ShellAPI, frxBarcode,
  frxClass, frxDBSet, Vcl.Menus, System.UITypes, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frCoreClasses, dxUIAClasses;

type
  TfrmAppliancePOItems = class(TForm)
    dsPOItems: TDataSource;
    pnlToolBar: TPanel;
    alDB: TActionList;
    acSave: TAction;
    acNewItem: TAction;
    acCancel: TAction;
    pnlPOInfo: TJvCaptionPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNewItem: TToolButton;
    dsPO: TDataSource;
    pnlPOItems: TJvCaptionPanel;
    grdItems: TcxGrid;
    tvItems: TcxGridDBTableView;
    tvItemsID: TcxGridDBColumn;
    tvItemsPO_Num: TcxGridDBColumn;
    tvItemsVendorID: TcxGridDBColumn;
    tvItemsRoom: TcxGridDBColumn;
    tvItemsBrand: TcxGridDBColumn;
    tvItemsModelNumber: TcxGridDBColumn;
    tvItemsPartDescription: TcxGridDBColumn;
    tvItemsPOPrice: TcxGridDBColumn;
    tvItemsOrderQuantity: TcxGridDBColumn;
    tvItemsOrderDate: TcxGridDBColumn;
    tvItemsOrderBy: TcxGridDBColumn;
    tvItemsInstallPrice: TcxGridDBColumn;
    tvItemsFreightPrice: TcxGridDBColumn;
    tvItemsLoginDate: TcxGridDBColumn;
    tvItemsLoginBy: TcxGridDBColumn;
    lvItems: TcxGridLevel;
    Label3: TLabel;
    edtPONum: TcxDBTextEdit;
    Label4: TLabel;
    Label1: TLabel;
    edtOrderRef: TcxDBTextEdit;
    Label2: TLabel;
    edtAmount: TcxDBCurrencyEdit;
    Label5: TLabel;
    mDescription: TcxDBMemo;
    Label6: TLabel;
    dsVendors: TDataSource;
    tvItemsAvailableFromFactory: TcxGridDBColumn;
    tvItemsScheduledDelivery: TcxGridDBColumn;
    tvItemsDeliveryDate: TcxGridDBColumn;
    dsJobInfo: TDataSource;
    Label7: TLabel;
    edtJobNum: TcxDBTextEdit;
    btnJobFolderLink: TButton;
    tvItemsExtPrice: TcxGridDBColumn;
    edtInstallPO: TcxDBImageComboBox;
    edtVendor: TcxDBLookupComboBox;
    tvItemsScanInBy: TcxGridDBColumn;
    tvItemsScanInDate: TcxGridDBColumn;
    tvItemsLocationIn: TcxGridDBColumn;
    tvItemsScanOutBy: TcxGridDBColumn;
    tvItemsScanOutDate: TcxGridDBColumn;
    ToolButton2: TToolButton;
    btnBarCodes: TToolButton;
    frxApplianceLabels: TfrxReport;
    frxDBPOItems: TfrxDBDataset;
    frxBarCodeObject1: TfrxBarCodeObject;
    dsLabels: TDataSource;
    frxApplianceSheet: TfrxReport;
    frxDBSheet: TfrxDBDataset;
    dsSheet: TDataSource;
    tvItemsLocationOut: TcxGridDBColumn;
    pmDelete: TPopupMenu;
    Delete1: TMenuItem;
    datPO: TFDQuery;
    qryVendors: TFDQuery;
    qryJobInfo: TFDQuery;
    qrySheet: TFDQuery;
    qryLabels: TFDQuery;
    datPOItems: TFDQuery;
    cmdDeleteItem: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acNewItemExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure btnBarCodesClick(Sender: TObject);
    procedure Delete1Click(Sender: TObject);
    procedure datPOItemsNewRecord(DataSet: TDataSet);
  private
    FPONum: integer;
    FUserID: string;
    procedure GetJobInfo(const aJobID: integer);
    procedure GetPOInfo(const aPONum: integer);
    procedure GetPOItems(const aPONum: integer);
    procedure GetLookupData();
    { Private declarations }
  public
    { Public declarations }
    property PONum: integer read FPONum write FPONum;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmAppliancePOItems: TfrmAppliancePOItems;

implementation

{$R *.dfm}

uses udmApplianceTracking;

{ TfrmAppliancePOItems }

procedure TfrmAppliancePOItems.acCancelExecute(Sender: TObject);
begin
  if datPO.State in [dsEdit, dsInsert] then datPO.Cancel;
  if datPOItems.State in [dsEdit, dsInsert] then datPOItems.Cancel;
  datPO.Cancel;
end;

procedure TfrmAppliancePOItems.acNewItemExecute(Sender: TObject);
begin
  if datPO.State in [dsEdit, dsInsert] then datPO.Post;
  if datPOItems.State in [dsEdit, dsInsert] then datPOItems.Post;
  grdItems.SetFocus;
  datPOItems.Insert;
end;

procedure TfrmAppliancePOItems.acSaveExecute(Sender: TObject);
begin
  if datPO.State in [dsEdit, dsInsert] then datPO.Post;
  if datPOItems.State in [dsEdit, dsInsert] then datPOItems.Post;
end;

procedure TfrmAppliancePOItems.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datPOItems.Active and (datPOItems.State in [dsEdit, dsInsert])) or
    (datPO.Active and (datPO.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
  acNewItem.Enabled := not(acSave.Enabled);
end;

procedure TfrmAppliancePOItems.btnBarCodesClick(Sender: TObject);
begin
  qryLabels.Close;
  qryLabels.ParamByName('PONum').Value := FPONum;
  qryLabels.Open;

  qrySheet.Close;
  qrySheet.ParamByName('PONum').Value := FPONum;
  qrySheet.Open;

  if frxApplianceSheet.PrepareReport then frxApplianceSheet.ShowPreparedReport;
  if frxApplianceLabels.PrepareReport then frxApplianceLabels.ShowPreparedReport;
end;

procedure TfrmAppliancePOItems.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmAppliancePOItems.datPOItemsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PO_Num').AsInteger := FPONum;
  DataSet.FieldByName('LoginDate').AsDateTime := Now;
  DataSet.FieldByName('LoginBy').AsString := FUserID;
end;

procedure TfrmAppliancePOItems.Delete1Click(Sender: TObject);
var
  iRecordID, iID : integer;
begin
  if (MessageDlg('Are you sure you want to Delete this Item?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    iRecordID := tvItems.Controller.SelectedRecords[0].RecordIndex;
    iID := StrToIntDef(VarToStr(tvItems.DataController.GetValue(iRecordID, tvItemsID.Index)),0);
    cmdDeleteItem.ParamByName('ID').Value := iID;
    cmdDeleteItem.Execute;
    GetLookupData();
    GetPOInfo(FPONum);
    GetPOItems(FPONum);
  end;
end;

procedure TfrmAppliancePOItems.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datPOItems.State in [dsEdit, dsInsert]) or
      (datPO.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datPO.Post;
      datPOItems.Post;
    end
    else
    begin
      datPO.Cancel;
      datPOItems.Cancel;
    end;
  end;
end;

procedure TfrmAppliancePOItems.FormShow(Sender: TObject);
begin
  GetLookupData();
  GetPOInfo(FPONum);
  GetPOItems(FPONum);
end;

procedure TfrmAppliancePOItems.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := aJobID;
  qryJobInfo.Open;
  btnJobFolderLink.Enabled := Length(qryJobInfo.FieldByName('JobFolderLink').AsString) > 0;
end;

procedure TfrmAppliancePOItems.GetLookupData;
begin
  qryVendors.Close;
  qryVendors.Open;
end;

procedure TfrmAppliancePOItems.GetPOInfo(const aPONum: integer);
begin
  datPO.Close;
  datPO.ParamByName('PONum').AsInteger := aPONum;
  datPO.Open;

  GetJobInfo(datPO.FieldByName('JobID').AsInteger);
end;

procedure TfrmAppliancePOItems.GetPOItems(const aPONum: integer);
begin
  datPOItems.Close;
  datPOItems.ParamByName('PONum').AsInteger := aPONum;
  datPOItems.Open;
end;

end.
