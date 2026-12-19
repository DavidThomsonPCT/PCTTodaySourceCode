unit ufrmItemEdit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxLabel, cxCurrencyEdit, cxDBEdit, System.UITypes;

type
  TfrmItemEdit = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    datItem: TFDQuery;
    dsItem: TDataSource;
    qryProducts: TFDQuery;
    dsProducts: TDataSource;
    qrySizes: TFDQuery;
    dsSizes: TDataSource;
    qryColors: TFDQuery;
    dsColors: TDataSource;
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    cbProductID: TcxDBLookupComboBox;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cbSizeID: TcxDBLookupComboBox;
    cbColorID: TcxDBLookupComboBox;
    edtOrderedQty: TcxDBCurrencyEdit;
    cxLabel5: TcxLabel;
    edtPrice: TcxDBCurrencyEdit;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbProductIDPropertiesChange(Sender: TObject);
    procedure cbSizeIDPropertiesChange(Sender: TObject);
    procedure cbColorIDPropertiesChange(Sender: TObject);
  private
    FItemID: integer;
    FUserID: string;
    FProductID, FSizeID, FColorID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ItemID: integer read FItemID write FItemID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmItemEdit: TfrmItemEdit;

implementation

{$R *.dfm}

uses udmPrecisionMerchandise;

procedure TfrmItemEdit.acCancelExecute(Sender: TObject);
begin
  datItem.Cancel;
end;

procedure TfrmItemEdit.acSaveExecute(Sender: TObject);
begin
  if datItem.State in dsEditModes then datItem.Post;
end;

procedure TfrmItemEdit.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datItem.Active and (datItem.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmItemEdit.cbColorIDPropertiesChange(Sender: TObject);
begin
  FColorID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmItemEdit.cbProductIDPropertiesChange(Sender: TObject);
begin
  FProductID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  qrySizes.Filter := 'ProductID = '+IntToStr(FProductID);
end;

procedure TfrmItemEdit.cbSizeIDPropertiesChange(Sender: TObject);
begin
  FSizeID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  qryColors.Filter := 'ProductID = '+IntToStr(FProductID) + ' AND SizeID = '+IntToStr(FSizeID);
end;

procedure TfrmItemEdit.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datItem.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datItem.Post
    else
      datItem.Cancel;
  end;
end;

procedure TfrmItemEdit.FormShow(Sender: TObject);
begin
  qryProducts.Close;
  qryProducts.Open();

  qrySizes.Close;
  qrySizes.Open();

  qryColors.Close;
  qryColors.Open();

  datItem.Close;
  datItem.ParamByName('ItemID').AsInteger := FItemID;
  datItem.Open();
end;

end.
