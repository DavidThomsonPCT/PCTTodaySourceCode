unit ufrmSoftwareList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, Vcl.StdCtrls,
  cxTextEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls,
  Vcl.Menus, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions,
  Vcl.ActnList, System.ImageList, Vcl.ImgList, cxImageList,
  Vcl.PlatformDefaultStyleActnCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client,System.UITypes, cxCalendar,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid;

type
  TfrmSoftwareList = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datSoftware: TFDQuery;
    dsSoftware: TDataSource;
    tvSoftware: TcxGridDBTableView;
    lvSoftware: TcxGridLevel;
    grdSoftware: TcxGrid;
    tvSoftwareID: TcxGridDBColumn;
    tvSoftwareAssetID: TcxGridDBColumn;
    tvSoftwareDescription: TcxGridDBColumn;
    tvSoftwareVersionInfo: TcxGridDBColumn;
    tvSoftwarePublisher: TcxGridDBColumn;
    tvSoftwareInstallDate: TcxGridDBColumn;
    tvSoftwareNotes: TcxGridDBColumn;
    tvSoftwareCreatedBy: TcxGridDBColumn;
    tvSoftwareCreatedDate: TcxGridDBColumn;
    Label2: TLabel;
    edtAssetID: TcxDBTextEdit;
    qryAssetUserInfo: TFDQuery;
    dsAssetUserInfo: TDataSource;
    edtModel: TcxDBTextEdit;
    edtUser: TcxDBTextEdit;
    Label1: TLabel;
    Label3: TLabel;
    lvOldAssSW: TcxGridLevel;
    tvOldAssSW: TcxGridDBTableView;
    qryOldAssSW: TFDQuery;
    dsOldAssSW: TDataSource;
    tvOldAssSWID: TcxGridDBColumn;
    tvOldAssSWManufacture: TcxGridDBColumn;
    tvOldAssSWProductName: TcxGridDBColumn;
    tvOldAssSWVersion: TcxGridDBColumn;
    tvOldAssSWPurchasedDate: TcxGridDBColumn;
    tvOldAssSWCostDetails: TcxGridDBColumn;
    tvOldAssSWProductKey: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datSoftwareNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datUserAssetsBeforePost(DataSet: TDataSet);
  private
    FAssetID: integer;
    { Private declarations }
    procedure SetAssetID(const Value: integer);
    procedure SaveSoftware;
  public
    { Public declarations }
    property AssetID: integer read FAssetID write SetAssetID;
  end;

var
  frmSoftwareList: TfrmSoftwareList;

implementation

{$R *.dfm}

uses udmAssets;

{ TfrmComputer }

procedure TfrmSoftwareList.acCancelExecute(Sender: TObject);
begin
  datSoftware.CancelUpdates;
end;

procedure TfrmSoftwareList.acNewExecute(Sender: TObject);
begin
  if datSoftware.State in [dsEdit, dsInsert] then datSoftware.Post;
  datSoftware.Insert;
end;

procedure TfrmSoftwareList.acSaveExecute(Sender: TObject);
begin
  SaveSoftware;
end;

procedure TfrmSoftwareList.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSoftware.Active and
      ((datSoftware.State in [dsEdit, dsinsert]) or  (datSoftware.ChangeCount > 0)));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmSoftwareList.datSoftwareNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssetID').AsInteger := FAssetID;
  DataSet.FieldByName('CreatedBy').AsString := GetEnvironmentVariable('UserName');
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
end;

procedure TfrmSoftwareList.datUserAssetsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssignedDate').AsDateTime := Now;
end;

procedure TfrmSoftwareList.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datSoftware.State in [dsEdit, dsInsert]) then datSoftware.Post;
  if (datSoftware.ChangeCount > 0) then
  begin
    if (MessageDlg('Save Changes?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveSoftware;
    end
    else
    begin
      datSoftware.CancelUpdates;
    end;
  end;
end;

procedure TfrmSoftwareList.FormShow(Sender: TObject);
begin
  qryAssetUserInfo.Close;
  qryAssetUserInfo.Open();

  qryOldAssSW.Close;
  qryOldAssSW.OPen();

  datSoftware.Close;
  datSoftware.ParamByName('AssetID').AsInteger := FAssetID;
  datSoftware.Open();
end;

procedure TfrmSoftwareList.SaveSoftware;
var
  iErrors: integer;
begin
  if datSoftware.State in [dsEdit, dsInsert] then datSoftware.Post;
  if datSoftware.ChangeCount > 0 then
  begin
    dmAssets.conAssets.StartTransaction;
    iErrors := datSoftware.ApplyUpdates;
    if iErrors = 0 then
    begin
      datSoftware.CommitUpdates;
      dmAssets.conAssets.Commit;
    end
    else
    dmAssets.conAssets.Rollback;
  end;
end;

procedure TfrmSoftwareList.SetAssetID(const Value: integer);
begin
  FAssetID := Value;
end;

end.
