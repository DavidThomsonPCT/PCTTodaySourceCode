unit ufrmConsumable;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, cxCurrencyEdit;

type
  TfrmConsumable = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label9: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datConsumable: TFDQuery;
    dsConsumable: TDataSource;
    edtDescription: TcxDBTextEdit;
    edtLocation: TcxDBLookupComboBox;
    edtLocationOther: TcxDBTextEdit;
    edtNotes: TcxDBMemo;
    edtOnHandQty: TcxDBCurrencyEdit;
    edtReOrderQty: TcxDBCurrencyEdit;
    Label2: TLabel;
    Label3: TLabel;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnAssetIDClick(Sender: TObject);
    procedure datConsumableNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datUserAssetsNewRecord(DataSet: TDataSet);
    procedure datUserAssetsBeforePost(DataSet: TDataSet);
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
  frmConsumable: TfrmConsumable;

implementation

{$R *.dfm}

uses udmAssets;

{ TfrmPrinter }

procedure TfrmConsumable.acCancelExecute(Sender: TObject);
begin
  datConsumable.Cancel;
end;

procedure TfrmConsumable.acNewExecute(Sender: TObject);
begin
  if datConsumable.State in [dsEdit, dsInsert] then datConsumable.Post;
  datConsumable.Insert;
  edtDescription.SetFocus;
end;

procedure TfrmConsumable.acSaveExecute(Sender: TObject);
begin
  if datConsumable.State in [dsEdit, dsInsert] then datConsumable.Post;
end;

procedure TfrmConsumable.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
   acSave.Enabled :=
    datConsumable.Active and (datConsumable.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmConsumable.btnAssetIDClick(Sender: TObject);
begin
  if not(datConsumable.State in [dsEdit, dsinsert]) then datConsumable.Edit;
  datConsumable.FieldByName('AssetID').AsInteger := dmAssets.GetAssetID('Printer');
end;

procedure TfrmConsumable.datConsumableNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('CreatedBy').AsString := GetEnvironmentVariable('UserName');
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
end;

procedure TfrmConsumable.datUserAssetsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssignedDate').AsDateTime := Now;
end;

procedure TfrmConsumable.datUserAssetsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssetID').AsInteger := datConsumable.FieldByName('AssetID').AsInteger;
end;

procedure TfrmConsumable.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datConsumable.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datConsumable.State in [dsEdit, dsInsert] then datConsumable.Post;
    end
    else
    begin
      datConsumable.Cancel;
    end;
  end;
end;

procedure TfrmConsumable.FormShow(Sender: TObject);
begin
  OpenLookups;
  datConsumable.Close;
  datConsumable.ParamByName('ID').AsInteger := FID;
  datConsumable.Open();
end;

procedure TfrmConsumable.OpenLookups;
begin
  dmAssets.qryLocations.Close;
  dmAssets.qryLocations.Open();
end;

procedure TfrmConsumable.SetID(const Value: integer);
begin
  FID := Value;
end;

end.
