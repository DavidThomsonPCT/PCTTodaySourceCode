unit ufrmSKUsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxDBLookupComboBox;

type
  TfrmSKUsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsSKUs: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlPrecisionMerchandiseFD: TJvCaptionPanel;
    datSKUs: TFDQuery;
    tvSKUs: TcxGridDBTableView;
    lvSKUs: TcxGridLevel;
    grdSKUs: TcxGrid;
    tvSKUsID: TcxGridDBColumn;
    qryProducts: TFDQuery;
    qrySizes: TFDQuery;
    qryColors: TFDQuery;
    dsProducts: TDataSource;
    dsSizes: TDataSource;
    dsColors: TDataSource;
    tvSKUsProductID: TcxGridDBColumn;
    tvSKUsSizeID: TcxGridDBColumn;
    tvSKUsColorID: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmSKUsDEF: TfrmSKUsDEF;

implementation

uses udmPrecisionMerchandise;

{$R *.dfm}

procedure TfrmSKUsDEF.acCancelExecute(Sender: TObject);
begin
  datSKUs.Cancel;
end;

procedure TfrmSKUsDEF.acNewExecute(Sender: TObject);
begin
  if datSKUs.State in [dsEdit, dsInsert] then datSKUs.Post;
  datSKUs.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmSKUsDEF.acSaveExecute(Sender: TObject);
begin
  if datSKUs.State in [dsEdit, dsInsert] then datSKUs.Post;
end;

procedure TfrmSKUsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datSKUs.Active and (datSKUs.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmSKUsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datSKUs.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datSKUs.Post
    else
      datSKUs.Cancel;
  end;
end;

procedure TfrmSKUsDEF.FormShow(Sender: TObject);
begin
  qryProducts.Close;
  qryProducts.Open();

  qrySizes.Close;
  qrySizes.Open();

  qryColors.Close;
  qryColors.Open();

  datSKUs.Close;
  datSKUs.Open;
end;


end.


