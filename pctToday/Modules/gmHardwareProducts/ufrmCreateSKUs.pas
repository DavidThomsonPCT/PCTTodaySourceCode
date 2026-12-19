unit ufrmCreateSKUs;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxHyperLinkEdit, cxDBEdit, cxMemo,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxTextEdit, Vcl.StdCtrls, cxGroupBox, cxCheckGroup, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, Datasnap.DBClient,
  Datasnap.Provider, cxCalendar, cxCheckBox, System.UITypes, cxImageComboBox,
  dxUIAClasses;

type
  TfrmCreateSKUs = class(TForm)
    JvCaptionPanel4: TJvCaptionPanel;
    qryProduct: TFDQuery;
    dsProduct: TDataSource;
    qryProductFinishes: TFDQuery;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlTop: TPanel;
    pnlProductInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    edtProductName: TcxDBTextEdit;
    mDescription: TcxDBMemo;
    edtWebSite: TcxDBHyperLinkEdit;
    pnlFinishes: TJvCaptionPanel;
    cgFinishes: TcxCheckGroup;
    pnlSizes: TJvCaptionPanel;
    datChoices: TFDQuery;
    dsChoices: TDataSource;
    tvSizes: TcxGridDBTableView;
    lvSizes: TcxGridLevel;
    grdSizes: TcxGrid;
    tvSizesID: TcxGridDBColumn;
    tvSizesProductID: TcxGridDBColumn;
    tvSizesLength: TcxGridDBColumn;
    tvSizesWidth: TcxGridDBColumn;
    tvSizesHardwareType: TcxGridDBColumn;
    btnCreateSKUs: TButton;
    dsSKU: TDataSource;
    datSKUs: TFDQuery;
    tvSKU: TcxGridDBTableView;
    lvSKU: TcxGridLevel;
    grdSKU: TcxGrid;
    tvSKUID: TcxGridDBColumn;
    tvSKUCenterToCenter: TcxGridDBColumn;
    tvSKUOverAll: TcxGridDBColumn;
    tvSKUHardwareType: TcxGridDBColumn;
    tvSKUDiscontinued: TcxGridDBColumn;
    acCreateSKUs: TAction;
    datChoicesThisOne: TBooleanField;
    tvSizesThisOne: TcxGridDBColumn;
    edtVendor: TcxDBTextEdit;
    qrySKUFinishes: TFDQuery;
    dsSKUFinishes: TDataSource;
    tvSKUFinish: TcxGridDBColumn;
    datChoicesID: TFDAutoIncField;
    datChoicesProductID: TIntegerField;
    tvSKUProductID: TcxGridDBColumn;
    tvSKUVendorID: TcxGridDBColumn;
    tvSKUProductFinishID: TcxGridDBColumn;
    tvSKUProductChoiceID: TcxGridDBColumn;
    tvSKUDiscontinuedBy: TcxGridDBColumn;
    tvSKUDiscontinuedReasonID: TcxGridDBColumn;
    tvSKULoggedBy: TcxGridDBColumn;
    tvSKULoggedDate: TcxGridDBColumn;
    qrySKUChoices: TFDQuery;
    dsSKUChoices: TDataSource;
    datSKUsID: TFDAutoIncField;
    datSKUsProductID: TIntegerField;
    datSKUsVendorID: TIntegerField;
    datSKUsProductFinishID: TIntegerField;
    datSKUsProductChoiceID: TIntegerField;
    datSKUsDiscontinuedDate: TSQLTimeStampField;
    datSKUsDiscontinuedBy: TStringField;
    datSKUsDiscontinuedReasonID: TIntegerField;
    datSKUsLoggedBy: TStringField;
    datSKUsLoggedDate: TSQLTimeStampField;
    datSKUsSKUFinish: TStringField;
    datSKUsSKUCenterToCenter: TFloatField;
    datSKUsSKUOverall: TFloatField;
    datSKUsSKUHardwareType: TStringField;
    qryHardwareTypes: TFDQuery;
    dsHardwareTypes: TDataSource;
    datChoicesHardwareTypeID: TIntegerField;
    datChoicesCenterToCenter: TFloatField;
    datChoicesOverall: TFloatField;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure qryProductAfterPost(DataSet: TDataSet);
    procedure datChoicesNewRecord(DataSet: TDataSet);
    procedure acCreateSKUsExecute(Sender: TObject);
    procedure tvSKUEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datSKUsNewRecord(DataSet: TDataSet);
  private
    FProductID, FVendorID: integer;
    FUserID: String;
    procedure GetProduct(const aProductID: integer);
    procedure GetChoices(const aProductID: integer);
    procedure GetFinishes(const aProductID: integer);
    procedure GetSKUs(const aProductID: integer);
    procedure SaveSKUs;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCreateSKUs: TfrmCreateSKUs;

implementation

{$R *.dfm}

uses udmHardwareProducts;

procedure TfrmCreateSKUs.acCancelExecute(Sender: TObject);
begin
  datChoices.Cancel;
  datSKUs.Cancel;
  if datChoices.ChangeCount > 0 then datChoices.CancelUpdates;
  if datSKUs.ChangeCount > 0 then datSKUs.CancelUpdates;
end;

procedure TfrmCreateSKUs.acCreateSKUsExecute(Sender: TObject);
var
  I, FHardwareFinishID, FChoiceID: Integer;
begin
  if datChoices.State in [dsEdit, dsInsert] then datChoices.Post;
  datSKUs.DisableControls;
  for I := 0 to cgFinishes.Properties.Items.Count - 1 do
  begin
    if cgFinishes.States[I] = cbsChecked then
    begin
      datChoices.First;
      while not datChoices.eof do
      begin
        if datChoices.FieldByName('ThisOne').AsBoolean then
        begin
          FHardwareFinishID := cgFinishes.Properties.Items[I].Tag;
          FChoiceID := datChoices.FieldByName('ID').AsInteger;
          if not(datSKUs.Locate('ProductID;VendorID;ProductFinishID;ProductChoiceID',
            VarArrayOf(
                  [FProductID,
                   FVendorID,
                   FHardwareFinishID,
                   FChoiceID]),[])) then
          begin
            datSKUs.Insert;
            datSKUs.FieldByName('ProductID').AsInteger := FProductID;
            datSKUs.FieldByName('VendorID').AsInteger := FVendorID;
            datSKUs.FieldByName('ProductFinishID').AsInteger := FHardwareFinishID;
            datSKUs.FieldByName('ProductChoiceID').AsInteger := FChoiceID;
            datSKUs.Post;
          end;
        end;
        datChoices.Next;
      end;

    end;
  end;
  datSKUS.First;
  datSKUs.EnableControls;
end;

procedure TfrmCreateSKUs.acNewExecute(Sender: TObject);
begin
  if datChoices.State in [dsEdit, dsInsert] then datChoices.Post;
  FProductID := 0;
  GetProduct(FProductID);
end;

procedure TfrmCreateSKUs.acSaveExecute(Sender: TObject);
begin
  if datChoices.State in [dsEdit, dsInsert] then datChoices.Post;
  SaveSKUs;
end;

procedure TfrmCreateSKUs.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSKUs.Active and (datSKUs.State in [dsEdit, dsInsert]) or (datSKUs.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
//  acCreateSKUs.Enabled := not(acSave.Enabled);
end;

procedure TfrmCreateSKUs.SaveSKUs;
var
  iErrors: integer;
begin
  if datSKUs.State in [dsEdit, dsInsert] then datSKUs.Post;
  if datSKUs.ChangeCount > 0 then
  begin
    dmHardwareProducts.conHardware.StartTransaction;
    iErrors := datSKUs.ApplyUpdates;
    if iErrors = 0 then
    begin
      datSKUs.CommitUpdates;
      dmHardwareProducts.conHardware.Commit;
    end
    else
    dmHardwareProducts.conHardware.Rollback;
  end;
end;

procedure TfrmCreateSKUs.tvSKUEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmCreateSKUs.qryProductAfterPost(DataSet: TDataSet);
begin
  FProductID := DataSet.FieldByName('ID').AsInteger;
  GetChoices(FProductID);
end;

procedure TfrmCreateSKUs.datChoicesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmCreateSKUs.datSKUsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmCreateSKUs.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datSKUs.State in [dsEdit, dsInsert]) then datSKUs.Post;
  if (datSKUs.ChangeCount > 0) or
      (datChoices.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveSKUs;
      if datChoices.State in [dsEdit, dsInsert] then datChoices.Post;
    end
    else
    begin
      datSKUs.Cancel;
    end;
  end;
end;

procedure TfrmCreateSKUs.FormShow(Sender: TObject);
begin
  qryHardwareTypes.Close;
  qryHardwareTypes.Open();

  GetProduct(FProductID);
end;

procedure TfrmCreateSKUs.GetFinishes(const aProductID: integer);
begin
  qryProductFinishes.Close;
  qryProductFinishes.ParamByName('ProductID').AsInteger := aProductID;
  qryProductFinishes.Open();

  qrySKUFinishes.Close;
  qrySKUFinishes.ParamByName('ProductID').AsInteger := aProductID;
  qrySKUFinishes.Open();

  cgFinishes.Properties.Items.Clear;
  while not qryProductFinishes.eof do
  begin
    with cgFinishes.Properties.Items.Add do
    begin
      Tag := qryProductFinishes.FieldByName('HardwareFinishID').AsInteger;
      Caption :=  qryProductFinishes.FieldByName('Finish').AsString;
    end;
    qryProductFinishes.Next;
  end;
  cgFinishes.Height := 50 +((cgFinishes.Properties.Items.Count - 1) * 21);
  qryProductFinishes.Close;
end;

procedure TfrmCreateSKUs.GetProduct(const aProductID: integer);
begin
  qryProduct.Close;
  qryProduct.ParamByName('ProductID').AsInteger := aProductID;
  qryProduct.Open();
  FVendorID := qryProduct.FieldByName('VendorID').AsInteger;

  datChoices.Close;
  if qryProduct.RecordCount = 1 then
  begin
    GetChoices(aProductID);
    GetFinishes(FProductID);
  end;

  datSKUs.Close;
  if qryProduct.RecordCount = 1 then GetSKUs(aProductID);
end;

procedure TfrmCreateSKUs.GetChoices(const aProductID: integer);
begin
  qrySKUChoices.Close;
  qrySKUChoices.ParamByName('ProductID').AsInteger := aProductID;
  qrySKUChoices.Open();

  datChoices.Close;
  datChoices.ParamByName('ProductID').AsInteger := aProductID;
  datChoices.Open();
end;

procedure TfrmCreateSKUs.GetSKUs(const aProductID: integer);
begin
  datSKUs.Close;
  datSKUs.ParamByName('ProductID').AsInteger := aProductID;
  datSKUs.Open();
end;

end.
