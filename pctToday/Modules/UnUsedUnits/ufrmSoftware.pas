unit ufrmSoftware;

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
    tvSoftwareUserID: TcxGridDBColumn;
    tvSoftwareDescription: TcxGridDBColumn;
    tvSoftwareVersionInfo: TcxGridDBColumn;
    tvSoftwarePublisher: TcxGridDBColumn;
    tvSoftwareInstallDate: TcxGridDBColumn;
    tvSoftwareNotes: TcxGridDBColumn;
    tvSoftwareCreatedBy: TcxGridDBColumn;
    tvSoftwareCreatedDate: TcxGridDBColumn;
    Label1: TLabel;
    Label2: TLabel;
    edtAssetID: TcxDBTextEdit;
    edtUserID: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnAssetIDClick(Sender: TObject);
    procedure datSoftwareNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datUserAssetsBeforePost(DataSet: TDataSet);
  private
    FAssetID: integer;
    FUserID: String;
    { Private declarations }
    procedure OpenLookups;
    procedure SetAssetID(const Value: integer);
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    property AssetID: integer read FAssetID write SetAssetID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmSoftwareList: TfrmSoftwareList;

implementation

{$R *.dfm}

uses udmAssets;

{ TfrmComputer }

procedure TfrmSoftwareList.acCancelExecute(Sender: TObject);
begin
  datSoftware.Cancel;
end;

procedure TfrmSoftwareList.acNewExecute(Sender: TObject);
begin
  if datSoftware.State in [dsEdit, dsInsert] then datSoftware.Post;

  datSoftware.Insert;
  edtMake.SetFocus;
end;

procedure TfrmSoftwareList.acSaveExecute(Sender: TObject);
begin
  if datSoftware.State in [dsEdit, dsInsert] then datSoftware.Post;
end;

procedure TfrmSoftwareList.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
   acSave.Enabled :=
    (datSoftware.Active and (datSoftware.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmSoftwareList.btnAssetIDClick(Sender: TObject);
begin
  if not(datSoftware.State in [dsEdit, dsinsert]) then datSoftware.Edit;
  datSoftware.FieldByName('AssetID').AsInteger := dmAssets.GetAssetID('Computer');
end;

procedure TfrmSoftwareList.datSoftwareNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssetID').AsInteger := FAssetID;
  DataSet.FieldByName('UserID').AsInteger := FUserID;
  DataSet.FieldByName('CreatedBy').AsString := GetEnvironmentVariable('UserName');
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
end;

procedure TfrmSoftwareList.datUserAssetsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssignedDate').AsDateTime := Now;
end;

procedure TfrmSoftwareList.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datSoftware.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datSoftware.State in [dsEdit, dsInsert] then datSoftware.Post;
    end
    else
    begin
      datSoftware.Cancel;
    end;
  end;
end;

procedure TfrmSoftwareList.FormShow(Sender: TObject);
begin
  OpenLookups;
  datSoftware.Close;
  datSoftware.ParamByName('AssetID').AsInteger := FAssetID;
  datSoftware.ParamByName('UserID').AsInteger := FUserID;
  datSoftware.Open();
end;

procedure TfrmSoftwareList.OpenLookups;
begin
  dmAssets.qryStatus.Close;
  dmAssets.qryStatus.Open();

  dmAssets.qryLocations.Close;
  dmAssets.qryLocations.Open();

  dmAssets.qryUsers.Close;
  dmAssets.qryUsers.Open();

  dmAssets.qryComputerType.Close;
  dmAssets.qryComputerType.Open();
end;

procedure TfrmSoftwareList.SetAssetID(const Value: integer);
begin
  FAssetID := Value;
end;

procedure TfrmSoftwareList.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
