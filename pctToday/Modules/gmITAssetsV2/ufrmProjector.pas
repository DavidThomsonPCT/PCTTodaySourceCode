unit ufrmProjector;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, dxUIAClasses;

type
  TfrmProjector = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label9: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datProjector: TFDQuery;
    dsProjector: TDataSource;
    edtStatus: TcxDBLookupComboBox;
    edtMake: TcxDBTextEdit;
    edtModel: TcxDBTextEdit;
    edtSerialNumber: TcxDBTextEdit;
    edtLocation: TcxDBLookupComboBox;
    edtLocationOther: TcxDBTextEdit;
    edtNotes: TcxDBMemo;
    datEmployeeAssets: TFDQuery;
    dsEmployeeAssets: TDataSource;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    btnAssetID: TButton;
    edtAssetID: TcxDBTextEdit;
    edtAssetUser: TcxDBLookupComboBox;
    btnClearUserAsset: TButton;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnAssetIDClick(Sender: TObject);
    procedure datProjectorNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datProjectorAfterOpen(DataSet: TDataSet);
    procedure btnClearUserAssetClick(Sender: TObject);
    procedure datEmployeeAssetsAfterOpen(DataSet: TDataSet);
    procedure datEmployeeAssetsNewRecord(DataSet: TDataSet);
    procedure datEmployeeAssetsBeforePost(DataSet: TDataSet);
  private
    FID: integer;
    procedure SetID(const Value: integer);
    { Private declarations }
    procedure OpenLookups;
  public
    { Public declarations }
    property ID: integer read FID write SetID;
  end;

var
  frmProjector: TfrmProjector;

implementation

{$R *.dfm}

uses udmAssets;

{ TfrmProjector }

procedure TfrmProjector.acCancelExecute(Sender: TObject);
begin
  datEmployeeAssets.Cancel;
  datProjector.Cancel;
end;

procedure TfrmProjector.acNewExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datProjector.State in [dsEdit, dsInsert] then datProjector.Post;
  datProjector.Insert;
  edtMake.SetFocus;
end;

procedure TfrmProjector.acSaveExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datProjector.State in [dsEdit, dsInsert] then datProjector.Post;
end;

procedure TfrmProjector.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
   acSave.Enabled :=
    datProjector.Active and (datProjector.State in [dsEdit, dsInsert]) or
    (datEmployeeAssets.Active and (datEmployeeAssets.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmProjector.btnAssetIDClick(Sender: TObject);
begin
  if not(datProjector.State in [dsEdit, dsinsert]) then datProjector.Edit;
  datProjector.FieldByName('AssetID').AsInteger := dmAssets.GetAssetID('Projector');
end;

procedure TfrmProjector.btnClearUserAssetClick(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  begin
    datEmployeeAssets.Delete;
  end;
end;

procedure TfrmProjector.datProjectorAfterOpen(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('AssetID').IsNull) then
  begin
    datEmployeeAssets.Close;
    datEmployeeAssets.ParamByName('AssetID').AsInteger := DataSet.FieldByName('AssetID').AsInteger;
    datEmployeeAssets.Open();
  end;
  btnAssetID.Enabled := DataSet.FieldByName('AssetID').IsNull;
  edtAssetUser.Enabled := not(DataSet.FieldByName('AssetID').IsNull);
end;

procedure TfrmProjector.datProjectorNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('StatusID').AsInteger := 3;
  DataSet.FieldByName('CreatedBy').AsString := GetEnvironmentVariable('UserName');
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
end;

procedure TfrmProjector.datEmployeeAssetsAfterOpen(DataSet: TDataSet);
begin
  btnClearUserAsset.Enabled := DataSet.RecordCount = 1;
end;

procedure TfrmProjector.datEmployeeAssetsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssignedDate').AsDateTime := Now;
end;

procedure TfrmProjector.datEmployeeAssetsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssetID').AsInteger := datProjector.FieldByName('AssetID').AsInteger;
end;

procedure TfrmProjector.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datProjector.State in [dsEdit, dsInsert]) or
      (datEmployeeAssets.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datProjector.State in [dsEdit, dsInsert] then datProjector.Post;
      if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
    end
    else
    begin
      datProjector.Cancel;
      datEmployeeAssets.Post;
    end;
  end;
end;

procedure TfrmProjector.FormShow(Sender: TObject);
begin
  OpenLookups;
  datProjector.Close;
  datProjector.ParamByName('ID').AsInteger := FID;
  datProjector.Open();
end;

procedure TfrmProjector.OpenLookups;
begin
  dmAssets.qryStatus.Close;
  dmAssets.qryStatus.Open();

  dmAssets.qryLocations.Close;
  dmAssets.qryLocations.Open();

  dmAssets.qryEmployees.Close;
  dmAssets.qryEmployees.Open();
end;

procedure TfrmProjector.SetID(const Value: integer);
begin
  FID := Value;
end;

end.
